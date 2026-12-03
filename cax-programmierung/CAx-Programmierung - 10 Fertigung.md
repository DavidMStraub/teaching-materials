---
marp: true
theme: hm
paginate: true
language: de
footer: CAx-Programmierung – D. Straub
headingDivider: 3
jupyter:
  jupytext:
    cell_metadata_filter: -all
    formats: ipynb,md
    text_representation:
      extension: .md
      format_name: markdown
      format_version: '1.3'
      jupytext_version: 1.17.3
  kernelspec:
    display_name: Python 3
    language: python
    name: python3
---

# Programmierung von CAx-Systemen

David Straub

### Gliederung

<style scoped>ol { columns: 2; }</style>

1. Einführung
2. Topologie
3. Grundformen
4. Kurven
5. Freiformgeometrie
6. Profile
7. Codequalität
8. Robustheit
9. Baugruppen
10. **Fertigung**
11. Simulation
12. Optimierung

## Fertigung

- **Netz** (*mesh*): wie die Datei für den Drucker entsteht und wie fein sie ist
- **Nennmaß** (*nominal size*) und **Spiel** (*clearance*): was die Konstruktion festlegt und was das Verfahren verlangt
- **Fertigungsprofil:** die Werte eines Verfahrens als eigene Daten, getrennt von den Parametern des Bauteils
- **Fertigungsgerechte Konstruktion** (*design for manufacturing*, DfM): Regeln des Verfahrens im Modell anwenden und mit Tests prüfen

*Durchgängiges Beispiel:* Zapfen der Grundplatte und Bohrung der Endplatte.

### Ausgangspunkt: der Modul-Code aus Einheit 8

```python
from dataclasses import dataclass

import cadquery as cq
from cadquery import func as cf

from w08.modul import ModulParam, endplatten

p = ModulParam()
```

### Einstieg: Die Teile passen nicht

Grundplatte und Endplatte kommen aus dem 3D-Drucker. Der Zapfen geht nicht in die Bohrung.

Drei Vorschläge aus dem Team:

1. In `ModulParam` den Wert `zapfen_d` von 16 auf 15,7 setzen.
2. In `endplatten` die Bohrung fest um 0,3 mm größer machen.
3. Im Slicer einstellen, dass Bohrungen größer gedruckt werden.

**Was bewirkt jeder Vorschlag? Was passiert jeweils, wenn die Grundplatte im nächsten Jahr gefräst wird?**

## Theorie A: vom Modell zum Teil

### Ein Netz aus Dreiecken

![bg right:35% 90%](assets/cax02_mesh.png)

- Das Modell ist ein **B-Rep**: Jede Fläche ist exakt, eine Bohrung ist ein echter Zylinder.
- Slicer, Bildschirm und FEM-Programm (Einheit 11) brauchen ein **Netz** (*mesh*) aus Dreiecken.
- **Tessellierung** (*tessellation*): exakte Geometrie in Dreiecke zerlegen.
- **STL** ist eine Liste von Dreiecken. Keine Einheiten, keine Namen, kein Baum.

### Vorhersage: die Bohrung im Netz

Erste Spur: die Datei, die an den Drucker geht. Sie exportieren die Endplatte als STL, die Bohrung hat im Modell Ø 16.

**Ist die Bohrung im Netz größer, kleiner oder gleich groß? Was heißt das für einen Zapfen Ø 16?**

### Der Kreis wird ein Vieleck

![bg right:40% 90%](assets/tessellierung_kreis.svg)

- Die Punkte liegen auf dem Kreis, die Sehnen innen. Bei n Punkten: $d_\text{min} = d \cdot \cos\frac{\pi}{n}$
- Die Bohrung im Netz ist kleiner als im Modell.

### Wie fein wird das Netz?

![w:760](assets/tessellierung_toleranzen.svg)

| Argument | Definition |
|---|---|
| `tolerance` (*linear deflection*) | größter Abstand *h* zwischen einem Segment und der exakten Kurve oder Fläche |
| `angularTolerance` (*angular deflection*) | größter Winkel *α* zwischen den Tangenten an beiden Enden eines Segments, in rad |

### Beide Grenzen zusammen

- Beide sind Obergrenzen. Das Netz wird so lange verfeinert, bis beide eingehalten sind.
- Am Kreis hängen beide zusammen: $h = r\,(1 - \cos\frac{\alpha}{2})$
- Bei kleinen Radien begrenzt *α* das Netz, bei großen Radien *h*.
- Feiner heißt: mehr Dreiecke, größere Datei. Gröber heißt: Bohrungen und Zapfen schrumpfen sichtbar.

### Das Netz exportieren

```python
unten, oben = endplatten(p).Solids()
unten.exportStl("endplatte.stl", tolerance=0.01, angularTolerance=0.1,
                relative=False)
```

- `relative=False`: `tolerance` gilt in mm. Mit `relative=True` (Standard) ist sie ein Anteil an der Größe der Kante.
- Mit `tolerance=0.01` schrumpft die Bohrung um höchstens 0,02 mm im Durchmesser.

### Nennmaß und Spiel

- **Nennmaß:** das Maß, das die Konstruktion festlegt. Zapfen und Bohrung haben beide das Nennmaß 16 mm.
- Auch mit feinem Netz trifft kein Verfahren das Nennmaß genau. Jedes weicht selbst ab:

| Verfahren | Abweichung des Verfahrens, Größenordnung |
|---|---|
| 3D-Druck (FDM) | Bohrungen 0,1 bis 0,3 mm zu klein, Außenmaße etwas zu groß |
| Fräsen | wenige Hundertstel, wenn gefordert |
| Laserschneiden | Schnittspalt (*kerf*) 0,1 bis 0,3 mm |

- **Spiel:** Die Bohrung ist um das Spiel größer als der Zapfen. Wie viel Spiel nötig ist, hängt vom Verfahren ab.

### Welche Werte gehören wohin?

Ihr `ModulParam`:

`zell_b`, `zell_h`, `zell_t`, `zell_r`, `n_zellen`, `spacer`, `tab_l`, `tab_b`, `tab_t`, `platten_rand`, `platten_t`, `zapfen_d`

**Welche dieser Werte ändern sich, wenn das Modul gefräst statt gedruckt wird? Welche könnte ein Verfahren trotzdem einschränken?**

### Bohrung oder Zapfen?

Zapfen und Bohrung sollen 0,3 mm Spiel haben. Drei Möglichkeiten:

- die Bohrung 0,3 mm größer
- den Zapfen 0,3 mm kleiner
- beide je 0,15 mm

**Woran entscheiden Sie? Was muss in jedem Fall gelten?**

### Das Fertigungsprofil als Dataclass

```python
@dataclass
class Fertigung:
    name: str                 # Unterordner im Release
    format: str               # Dateiendung für die Fertigung
    spiel: float              # mm, Bohrung größer als der Zapfen
    fraeser_d: float | None   # mm, Fräser für Taschen; None: wird nicht gefräst

DRUCK = Fertigung(name="druck", format="stl", spiel=0.3, fraeser_d=None)
FRAESEN = Fertigung(name="fraesen", format="step", spiel=0.05, fraeser_d=6.0)
```

- Aufgebaut wie `ModulParam` aus Einheit 7: ein Wert je Feld, mit Typ und Einheit.
- `ModulParam` beschreibt das Bauteil, `Fertigung` das Verfahren. Die Werte sind Beispiele, die echten Werte liefert die Fertigung.
- Großbuchstaben (`DRUCK`) heißen: Konstante, wird nicht verändert (Einheit 7).

### Das Spiel im Modell

```python
def endplatte_fuer(p: ModulParam, f: Fertigung) -> cf.Shape:
    """Untere Endplatte mit Bohrung für das Verfahren f."""
    unten, _ = endplatten(p).Solids()
    if p.zapfen_d is None:                        # ohne Zapfen keine Bohrung
        return unten
    bohrung = cf.cylinder(d=p.zapfen_d + f.spiel, h=p.platten_t + 2)
    return unten - bohrung.moved(cf.Location((0, 0, -1)))

gedruckt = endplatte_fuer(p, DRUCK)
gefraest = endplatte_fuer(p, FRAESEN)
```

- `endplatten(p)` bleibt unverändert und liefert das Teil mit Nennmaß.
- Wir legen das Spiel in die Bohrung. Entscheidend ist, dass es an genau einer Stelle dazukommt, aus dem Profil.
- `_` nimmt die obere Platte auf, die hier nicht gebraucht wird.

## Praktikum A: Profile und Spiel

### Aufgabe 1: Fertigungsprofile

Legen Sie `w10/fertigung.py` an.

1. Übernehmen Sie `Fertigung`, `DRUCK` und `FRAESEN` von der Folie.
2. Schreiben Sie `endplatte_fuer(p, f)`.
3. Zeigen Sie beide Varianten nebeneinander im Viewer. Sieht man den Unterschied?
4. Geben Sie den Bohrungsdurchmesser beider Varianten aus.

*Hinweis:* Die Kreiskanten eines Teils liefert `teil.edges("%CIRCLE").Edges()`, den Radius einer Kante `kante.radius()`.

### Aufgabe 2: Ein Test für alle Profile

Schreiben Sie in `tests/test_w10.py` einen Test, der für `DRUCK` und `FRAESEN` prüft:

1. Zapfen und Bohrung durchdringen sich nicht.
2. Jede Kreiskante der Endplatte hat mindestens den Durchmesser `zapfen_d + f.spiel`.

Ergänzen Sie ein drittes Profil mit `spiel=0.0`. Beide Tests bleiben grün, die gedruckten Teile passen trotzdem nicht. Was prüfen Ihre Tests, was nicht? Wo müsste der Fehler auffallen?

### Aufgabe 2: Hinweise

*Hinweise:* `for f in [DRUCK, FRAESEN]:` im Test. Vor `p.zapfen_d + f.spiel` verengen: `assert p.zapfen_d is not None` (Einheit 7). Durchdringen wie in Einheit 9: `(a * b).Volume() > 0`. Der Zapfen sitzt bei z = 0 bis `platten_t` in der Bohrung: `cf.cylinder(d=p.zapfen_d, h=p.platten_t)`.

### Aufgabe 3: Ein Probekörper

Den richtigen Wert für `DRUCK.spiel` findet man durch Ausprobieren, mit einem **Probekörper** (*test coupon*).

Schreiben Sie in `w10/probe.py` eine Funktion `probekoerper(zapfen_d, spiele)`: eine Platte, 4 mm dick, mit einer Bohrung `zapfen_d + s` für jedes Spiel `s` aus der Liste `spiele`.

*Prüfen:* Mit `spiele=[0.1, 0.2, 0.3, 0.4]` hat die Platte vier Zylinderflächen: `len(platte.faces("%CYLINDER").Faces())`.

*Zusatz:* ein passender Zapfen `zapfen_d` auf einer kleinen Scheibe. Wer Zugang zu einem Drucker hat, kann beides drucken.

### Aufgabe 3: Wie fein muss das Netz sein?

Exportieren Sie die Platte mit `relative=False` viermal, mit diesen Paaren aus `tolerance` und `angularTolerance`:

(0.01, 0.1), (0.01, 1.0), (1.0, 0.1), (1.0, 1.0)

1. Sagen Sie vorher: Welche Dateien sind fast gleich groß, welche viel kleiner?
2. Vergleichen Sie die Dateigrößen. Erklären Sie das Ergebnis mit den beiden Grenzen.
3. Im gröbsten Netz hat jede Bohrung 13 Punkte. Wie groß ist dort die Bohrung mit dem kleinsten Spiel? Passt der Zapfen noch?
4. Wählen Sie Werte für den Export und begründen Sie sie in einem Kommentar.

## Theorie B: Regeln im Modell

### Regeln der Verfahren

| Verfahren | Regel, Beispiel | im Modell |
|---|---|---|
| 3D-Druck (FDM) | Überhang (*overhang*) höchstens 45° ohne Stützstruktur (*support*) | Lage auf dem Druckbett |
| Fräsen | Innenecken mindestens mit dem Radius des Fräsers | Rundungen an Taschen |
| Laserschneiden | nur ebene Konturen, Loch-Ø mindestens Blechdicke | 2D-Kontur, Kreiskanten |

Eine Regel kann das Modell **anwenden**: Es baut sich passend zum Verfahren. Oder ein Test **prüft** sie.

### Eine Regel anwenden

```python
def tasche(f: Fertigung, l: float, b: float, t: float) -> cf.Shape:
    """Werkzeug für eine Tasche l × b × t, Ecken passend zum Verfahren."""
    werkzeug = cf.box(l, b, t)
    if f.fraeser_d is not None:
        werkzeug = cf.fillet(werkzeug, werkzeug.edges("|Z"), f.fraeser_d / 2)
    return werkzeug

print(tasche(FRAESEN, 60, 20, 4).isValid())     # True
```

Ein Fräser kann keine scharfe Innenecke fräsen. Mit `FRAESEN` bekommt die Tasche Ecken mit dem Radius des Fräsers.

**Mit `DRUCK` bleiben die Ecken scharf. Ist das richtig? Was müsste für ein Laser-Profil gelten?**

### Eine Regel prüfen

```python
def zu_kleine_loecher(teil: cf.Shape, min_d: float) -> list[float]:
    """Durchmesser aller Kreiskanten, die kleiner als min_d sind."""
    zu_klein = []
    for kante in teil.edges("%CIRCLE").Edges():
        d = 2 * kante.radius()
        if d < min_d:
            zu_klein.append(d)
    return zu_klein

# Laser-Regel: Loch mindestens so groß wie die Blechdicke
blech_t = p.platten_t
print(zu_kleine_loecher(endplatte_fuer(p, DRUCK), blech_t))     # []
```

- Das Muster kennen Sie von `pruefe` aus Einheit 8: über Teile des Modells laufen, mit dem Grenzwert vergleichen, Verstöße sammeln.
- Eine leere Liste heißt: Die Regel ist erfüllt.

### Überhang

Ein FDM-Drucker legt Schicht auf Schicht. Jede Schicht braucht Material darunter. Eine Fläche, die flacher als 45° nach unten zeigt, hängt über.

**Die Endplatte soll gedruckt werden. Welche Flächen hängen über, wenn sie flach auf dem Druckbett liegt? Welche, wenn sie hochkant steht?**

### Überhang: flach und hochkant

![w:820](assets/ueberhang.svg)

**Angenommen, Sie müssen hochkant drucken. Wie müsste die Bohrung aussehen, damit nichts überhängt? Welches Feld bräuchte `Fertigung` dafür?**

### Wer gleicht aus?

Ihr Profil `DRUCK` hat `spiel=0.3`. Das Labor stellt im Slicer ein, dass Bohrungen 0,2 mm größer gedruckt werden.

**Was passiert mit Ihrer Bohrung? Wo gehört die Information hin, damit das nicht passiert?**

### Release je Verfahren

Das Release aus Einheit 9 erzeugt eine Datei für alle. Jetzt bekommt jedes Verfahren seine eigene:

| Verfahren | Datei | steht nicht in der Datei |
|---|---|---|
| 3D-Druck | STL | Material, Lage auf dem Druckbett, Einstellungen im Slicer |
| Fräsen | STEP | Toleranzen, Oberflächen, Nullpunkt |

Was nicht in der Datei steht, geht als Text mit.

## Praktikum B: Regeln und Release

### Aufgabe 4: Taschen in der Grundplatte

In die Grundplatte kommt eine Tasche für Kabel: 60 × 20 mm, 3 mm tief, Mitte bei y = 25.

1. Schreiben Sie `grundplatte_fuer(p, f)` mit der Tasche aus `tasche(f, ...)`.
2. Schreiben Sie `zu_kleine_radien(teil, fraeser_d)` nach dem Muster von `zu_kleine_loecher`. Sie meldet alle Kreiskanten mit Radius unter `fraeser_d / 2`.
3. Für `FRAESEN`: Die Funktion meldet Kanten. Welche, und sind sie ein Problem?
4. Prüfen Sie die Druck-Variante mit einem Fräser Ø 6. Die Tasche hat scharfe Ecken. Was meldet Ihre Funktion, und warum?

### Aufgabe 4: Hinweise

*Hinweise:* `from w09.baugruppe import grundplatte, GRUNDPLATTE_T`. Die Tasche beginnt 3 mm unter der Oberseite: `cf.Location((0, 25, GRUNDPLATTE_T - 3))`. Machen Sie das Werkzeug 1 mm höher als die Tasche, damit es oben übersteht (Einheit 8).

### Aufgabe 5: Release je Verfahren

Schreiben Sie in `w10/release.py` eine Funktion `release(p, f, ordner)`:

1. Sie legt den Unterordner `f.name` an.
2. Sie schreibt Grundplatte und Endplatte für das Verfahren `f`, im Format `f.format`.
3. Sie schreibt eine Datei `hinweise.txt` mit Verfahren, Spiel und dem, was nicht in der Datei steht.

### Aufgabe 5: Prüfen und Hinweise

*Prüfen:* Ein Test erzeugt beide Releases in `tmp_path` und prüft, dass alle Dateien existieren: `(tmp_path / "druck" / "endplatte.stl").exists()`.

*Hinweise:* `tmp_path` ist ein Ordner, den pytest jedem Test frisch übergibt. Eine Textdatei schreiben Sie wie die CSV-Datei aus Einheit 9: `datei.write(f"Spiel: {f.spiel} mm\n")`. Für STL und STEP brauchen Sie ein `if`.

### Aufgabe 6 *(Zusatz)*: Ein Laser-Profil

1. Legen Sie ein Profil `LASER` an mit `format="dxf"` und einem Spiel Ihrer Wahl.
2. Die Laser-Regel steht noch als `blech_t` im Code. Ergänzen Sie `Fertigung` um ein Feld `min_loch_d` und prüfen Sie mit `zu_kleine_loecher`.
3. Exportieren Sie die Kontur der Endplatte als DXF: `cq.exporters.export(teil.faces("<Z"), "endplatte.dxf")`.
4. Warum lässt sich die Grundplatte so nicht lasern? Was müsste sich an der Konstruktion ändern?

## Abschluss

### Was ändern Sie jetzt?

1. Ein neuer Drucker druckt Bohrungen genauer. Was ändern Sie im Code?
2. Die Grundplatte soll künftig gelasert werden. Reicht ein neues Profil?
3. Zurück zum Einstieg: Welcher der drei Vorschläge hätte funktioniert, und bis wann?

### Leseauftrag & Ausblick

- **Leseauftrag:** Buch Kapitel 10, Abschnitte zu STL und zum Druck
- **Vertiefung:** Drucken Sie Ihren Probekörper und tragen Sie das Spiel, das passt, in `DRUCK` ein.
- **Nächste Woche:** Simulation: ein zweites Netz, diesmal durch das ganze Volumen
- Bis dahin: `w10/` und `tests/test_w10.py` committet und gepusht, Pipeline grün
