---
marp: true
theme: hm
paginate: true
language: de
footer: CAx-Programmierung – D. Straub
headingDivider: 3
math: katex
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
10. Fertigung
11. Simulation
12. **Optimierung**

## Optimierung

- **Ziel und Grenzen aus dem CAD-Modell:** Länge, Abstand, Krümmung, Volumen direkt vom Kernel messen
- **Eine robuste Zielfunktion:** Verletzungen als stetiges Maß, Fehler im Modell als `inf`
- **Lokal oder global suchen:** Nelder-Mead und Differential Evolution
- **Das Ergebnis am Modell prüfen**

*Durchgängiges Beispiel:* eine Kühlleitung, die an einem Steuergerät vorbei verlegt wird.

### Einstieg: Wo verläuft die Leitung?

![bg right:52% 98%](assets/leitung_aufgabe.png)

Eine Kühlleitung mit Ø 10 mm führt von Anschluss A zu Anschluss B. Beide Anschlüsse zeigen in x-Richtung.

Zum Steuergerät müssen mindestens 5 mm Spalt bleiben.

**Wo würden Sie die Leitung verlegen? Woran messen Sie, ob ein Verlauf besser ist als ein anderer?**

### Warum mit CAD optimieren?

- Ziel und Grenzen hängen an der Geometrie: Länge der Leitung, Abstand zum Bauteil, Biegeradius.
- Für ein gedrehtes, verrundetes Gehäuse und weitere Bauteile gibt es keine Formel für den Abstand. Der Kernel misst ihn für jede Form, auch für ein importiertes STEP-Teil.
- Das Ergebnis ist das Modell selbst. Es geht ohne Übertragung in die Baugruppe und in die Fertigung.

### Die Pipeline

![w:1100](assets/leitung_pipeline.svg)

- **Designvariablen** (*design variables*): die Zahlen, die der Optimierer ändern darf. Hier die Lage eines Zwischenpunkts der Leitung.
- Für jedes neue x wird das Modell neu gebaut und neu gemessen.
- Aufbau wie die FEM-Pipeline aus Einheit 11, mit Kernel-Abfragen statt FEM.

### Das Modell als Funktion

```python
import cadquery as cq
from cadquery import func as cf

Z = 20.0                                       # Höhe der Leitung in mm
A = cq.Vector(0, 0, Z)                          # Anschluss A
B = cq.Vector(240, 20, Z)                       # Anschluss B
RICHTUNG = cq.Vector(1, 0, 0)                   # beide Anschlüsse zeigen in x

roh = cf.box(64, 44, 60)
geraet = cf.fillet(roh, roh.edges("|Z"), 10).moved(x=100, rz=35)

def leitung(x: float, y: float) -> cq.Edge:
    """Mittellinie der Leitung: Spline von A über (x, y) nach B."""
    return cq.Edge.makeSpline([A, cq.Vector(x, y, Z), B],
                              tangents=[RICHTUNG, RICHTUNG])
```

- `cf.spline` aus Einheit 5 kann keine Richtung an den Enden vorgeben. `cq.Edge.makeSpline` kann es: `tangents` gibt die Richtung am ersten und letzten Punkt vor.

### Was der Kernel misst

| Abfrage | liefert | Zeit |
|---|---|---|
| `e.Length()` | Länge einer Kurve | 0,002 ms |
| `e.curvatures(stellen)` | Krümmung an 100 Stellen (Einheit 4) | 0,7 ms |
| `teil.Volume()` | Volumen | 0,3 ms |
| `e * teil` | Schnitt: der Teil von `e` im Körper | 2 ms |
| `e.distance(teil)` | kleinster Abstand zwischen zwei Formen | 7 ms |
| `cf.sweep(profil, e)` | Rohr als Körper (Einheit 6) | 6 ms |

Gemessen an dieser Szene. Eine Auswertung von Länge und Abstand kostet etwa 7 ms: Tausende Auswertungen dauern Sekunden.

### Ziel und Nebenbedingung

- **Zielfunktion** (*objective function*): die Zahl, die klein werden soll. Hier die Länge `e.Length()`.
- **Nebenbedingung** (*constraint*): was erfüllt bleiben muss. Hier: Abstand der Mittellinie zum Steuergerät mindestens 10 mm, also Rohrradius 5 mm plus Spalt 5 mm.

```python
ABSTAND = 10.0                                  # mm, Rohrradius + Spalt

e = leitung(100, 45)
print(e.Length(), e.distance(geraet))
```

**Die Leitung schneidet das Steuergerät einmal knapp an der Ecke, einmal mitten durch. Was liefert `e.distance(geraet)` in beiden Fällen?**

### Ein Maß für die Durchdringung

- `distance` liefert bei **jeder** Durchdringung 0, oft als `1e-14` statt genau 0. Der Optimierer kann eine knappe nicht von einer schlimmen Durchdringung unterscheiden.
- Ein zweites Maß aus dem Kernel: die Länge der Leitung im Gerät.

```python
def verletzung(e: cq.Edge) -> float:
    """0, wenn genug Abstand bleibt, sonst in mm: wie weit daneben."""
    d = e.distance(geraet)
    if d > 1e-6:                        # Berührung liefert 1e-14, nicht 0
        return max(0.0, ABSTAND - d)
    innen = 0.0
    for stueck in (e * geraet).Edges():  # Stücke der Leitung im Gerät
        innen += stueck.Length()
    return ABSTAND + innen
```

- Bei Berührung fehlen genau `ABSTAND` mm. Mit `ABSTAND + innen` wächst die Verletzung beim Eindringen ohne Sprung weiter.

### Stetige Maße statt Ja oder Nein

| Ja/Nein | stetiges Maß aus dem Kernel |
|---|---|
| Kollidiert die Kurve? | fehlender Abstand, Länge im Körper (mm) |
| Durchdringen sich zwei Körper? | Schnittvolumen `(a * b).Volume()` (mm³, Einheit 9) |
| Passt das Teil in den Bauraum? | Volumen außerhalb des Bauraums (mm³) |
| Ist der Bogen zu eng? | fehlender Radius (mm) |

- Ein Optimierer vergleicht nur Zahlen. „Nein“ und „ein bisschen nein“ müssen verschiedene Zahlen sein.
- Verschiedene Einheiten (mm, mm³) brauchen eigene Gewichte.

### Die Zielfunktion für scipy

```python
import numpy as np

RHO = 10.0                                      # Gewicht: mm Länge je mm Verletzung

def ziel(p: np.ndarray) -> float:
    x, y = p
    try:
        e = leitung(x, y)
    except Exception:                           # Modell nicht baubar
        return float("inf")
    return e.Length() + RHO * verletzung(e)
```

- `scipy.optimize` übergibt ein Array und erwartet eine Zahl zurück.
- **Strafterm** (*penalty*): Verletzung mal Gewicht, zur Länge addiert. Ohne Verletzung zählt nur die Länge.

### Wann das Modell nicht gebaut werden kann

`except Exception` in `ziel` fängt jeden Fehler ab, auch die des Kernels. `inf` ist schlechter als jede baubare Variante.

```python
try:
    cq.Edge.makeSpline([A, A, B], tangents=[RICHTUNG, RICHTUNG])
except Exception as fehler:
    print(type(fehler).__name__)        # Standard_ConstructionError: zwei gleiche Punkte
```

- Ein Optimierer probiert auch unsinnige Werte: doppelte Punkte, zu große Radien (Einheit 8), Boolesche Operationen, die scheitern.
- Eine einzige Ausnahme würde den ganzen Lauf beenden. Mit `inf` geht die Suche weiter.

### Minimieren mit scipy

```python
from scipy.optimize import minimize

grenzen = [(20, 220), (-100, 100)]             # je Variable: (min, max)
res = minimize(ziel, x0=[110, 70], method="Nelder-Mead", bounds=grenzen)
print(res.x)                                   # beste Designvariablen
print(res.fun)                                 # Zielwert dort
print(res.nfev)                                # wie oft ziel aufgerufen wurde
print(res.success)                             # False, wenn die Suche abgebrochen wurde
```

- `minimize` ruft `ziel` immer wieder auf und behält den besten Punkt.
- `x0`: der Startpunkt. `bounds`: der erlaubte Bereich. `method`: das Verfahren, hier Nelder-Mead.

### Die Landkarte der Zielfunktion

![bg right:50% 98%](assets/leitung_landkarte_leer.png)

Für jeden Zwischenpunkt (x, y) einmal `ziel` ausgewertet: 6 561 Auswertungen, 70 s.

- Dunkel: kurze Leitung mit genug Abstand.
- Gelb: Die Strafe ist groß, die Leitung kommt dem Gerät zu nah.
- Weiße Linie: das Steuergerät.

**Wo liegt das Optimum? Was macht ein Verfahren, das von einem Startpunkt aus immer bergab geht?**

### Zwei Täler: links oder rechts vorbei

![bg right:50% 98%](assets/leitung_landkarte.png)

`minimize` mit Nelder-Mead von zwei Startpunkten (Kreise):

| Start | Ergebnis | Länge | Abstand |
|---|---|---|---|
| (110, 70) | oben vorbei | 252,5 mm | 10,0 mm |
| (110, −70) | unten vorbei | 270,4 mm | 10,0 mm |

Die Geometrie lässt zwei Wege zu. Jeder hat sein eigenes Tal, und ein Verfahren, das nur bergab geht, bleibt in dem Tal, in dem es startet.

### Das Ergebnis im Modell

![bg right:62% 96%](assets/leitung_szene.png)

- Beide Leitungen halten den Mindestabstand genau ein.
- Die obere ist 18 mm kürzer.

### Warum ableitungsfreie Verfahren?

Eine CAD-Zielfunktion hat:

- **Sprünge:** `inf` bei nicht baubarem Modell
- **Knicke:** `max(0.0, ...)` an der Grenze, Wechsel von „Abstand“ zu „Länge im Gerät“
- **Rauschen:** `1e-14` statt 0, Toleranzen des Kernels

Eine Ableitung ist dort nicht definiert oder sinnlos. **Ableitungsfreie Verfahren** (*derivative-free methods*) vergleichen nur Zielwerte: Welcher Punkt ist besser?

### Nelder-Mead: lokal

- Nelder-Mead hält ein Dreieck aus drei Punkten (bei zwei Variablen). Den schlechtesten Punkt spiegelt es an den beiden anderen. Ist er dort besser, wird das Dreieck größer, sonst schrumpft es.
- Schnell: hier 110 bis 225 Auswertungen, also 1 bis 2 s.
- Findet das Tal, in dem es startet. Der Startpunkt `x0` entscheidet.

### Differential Evolution: global

```python
from scipy.optimize import differential_evolution

res = differential_evolution(ziel, grenzen, seed=1, tol=1e-8, polish=False)
```

- Eine **Population** von Punkten, verteilt über den ganzen erlaubten Bereich. Für jeden Punkt entsteht aus drei anderen ein Versuchspunkt $a + F\,(b - c)$, $F$ zufällig zwischen 0,5 und 1. Ist der Versuch besser, ersetzt er den Punkt.
- Kein Startpunkt nötig. Findet hier das obere Tal: 252,5 mm. Preis: 1 410 Auswertungen, 11 s.

### Differential Evolution: die Einstellungen

- `tol`: wann die Suche aufhört. Mit dem Standardwert stoppt sie hier nach 300 Auswertungen bei 252,6 mm, 0,06 mm vor der Grenze.
- `polish=False`: Sonst rechnet scipy am Ende mit Ableitungen nach, und die scheitern an `inf`.
- `seed=1`: gleiche Zufallszahlen bei jedem Lauf, das Ergebnis ist wiederholbar.

**Eine Auswertung mit FEM aus Einheit 11 dauert 0,4 s statt 7 ms. Wie lange dauert dann Differential Evolution?**

### Aktive Nebenbedingung

Am Optimum ist der Abstand genau 10,0 mm: Die Nebenbedingung ist **aktiv** (*active constraint*). Sie bestimmt das Ergebnis, ohne sie wäre die Leitung kürzer.

Eine Nebenbedingung mit Luft am Optimum spielt dort keine Rolle.

**Der Spalt wird 8 mm statt 5 mm. Wird die Leitung länger, kürzer oder bleibt sie gleich lang? Wie groß ist der Abstand der Mittellinie am neuen Optimum?**

### Das Gewicht des Strafterms

Optimum oben, je nach Gewicht:

| `RHO` | Abstand am Optimum |
|---|---|
| 0,5 | 0,78 mm |
| 2 | 10,000 mm |
| 10 | 10,000 mm |

- 1 mm mehr Abstand kostet hier etwa 0,7 mm Länge: Mit 13 statt 10 mm Abstand wird die Leitung 2,2 mm länger.
- Ist `RHO` kleiner, ist Schrammen billiger als Ausweichen. Ist `RHO` größer, trifft das Optimum die Grenze genau.

### Das Ergebnis am Modell prüfen

```python
e = leitung(*res.x)
assert e.distance(geraet) >= ABSTAND - 1e-3      # Grenze eingehalten?

profil = cf.face(cf.wire(cf.circle(5))).moved(e.locationAt(0))
rohr = cf.sweep(profil, e)                        # Rohr als Körper
assert rohr.isValid()
assert (rohr * geraet).Volume() == 0              # keine Durchdringung
cf.compound([rohr, geraet]).exportStep("leitung.step")
```

- Das Optimum wird neu gebaut und mit dem Kernel nachgemessen, wie die Prüfungen aus Einheit 8.

**Ein Rohr mit Ø 10 mm um einen Bogen mit Radius 2,5 mm durchdringt sich selbst. `rohr.isValid()` meldet trotzdem `True`. Was folgt daraus für die Zielfunktion?**

### Der Biegeradius als Nebenbedingung

Ein Schlauch lässt sich nicht beliebig eng biegen, hier mindestens mit Radius 30 mm.

- Krümmung $\kappa$ aus Einheit 4, Krümmungsradius $R = 1/\kappa$.
- Der Kernel liefert die Krümmung an vielen Stellen der Kurve auf einmal: `e.curvatures(stellen)`, mit `stellen` von 0 bis 1 wie bei `curvatureAt`.
- Eine zweite Verletzung in mm, wie der Abstand. Verhindert auch das sich selbst durchdringende Rohr, das `isValid` nicht findet.

### Ein Gerät mit Stecker

Das Steuergerät bekommt einen Stecker:

```python
stecker = cf.box(24, 20, 30).moved(y=30, z=10)
geraet = (cf.fillet(roh, roh.edges("|Z"), 10) + stecker).moved(x=100, rz=35)

res = differential_evolution(ziel, grenzen, seed=1, tol=1e-8, polish=False)
```

- `ziel` und `verletzung` bleiben unverändert. Sie lesen `geraet` bei jedem Aufruf neu.
- Ebenso ginge ein Teil aus `importStep` (Einheit 2).

**Wo verläuft die Leitung jetzt?**

### Das Optimum mit Stecker

![bg right:62% 96%](assets/leitung_stecker.png)

- 260,7 mm lang
- Abstand 10,0 mm zu Gerät und Stecker
- 1 770 Auswertungen, 18 s

### Rechenzeit je Auswertung

| Zielfunktion | eine Auswertung | 1 400 Auswertungen |
|---|---|---|
| Kernel-Abfragen (diese Leitung) | 7 ms | 10 s |
| Netz und FEM, `lc=6` (Einheit 11) | 0,4 s | 10 min |
| Netz und FEM, `lc=4` | 1,2 s | 30 min |
| große FEM-Modelle | Minuten | Tage |

- Bei teuren Auswertungen: lokales Verfahren mit gutem Startpunkt, gröberes Netz in der Schleife, am Ende einmal fein nachrechnen.
- **Ersatzmodell** (*surrogate model*): einige teure Rechnungen gezielt verteilen, eine billige Näherung hindurchlegen und diese optimieren.

### Eine CAD-Zielfunktion in fünf Schritten

1. Aus den Designvariablen das Modell bauen.
2. Mit dem Kernel messen: Länge, Abstand, Volumen, Krümmung.
3. Jede Verletzung als stetiges Maß, mit einem Gewicht passend zur Einheit.
4. Nicht baubares Modell: `inf`.
5. Das Optimum neu bauen und am Modell prüfen.

### Fragen zum Abschluss

1. Warum misst der Kernel Abstand und Länge, statt dass Sie eine eigene Formel aufstellen?
2. Ein Optimum hat 0,03 mm zu wenig Abstand. Woran kann es liegen?
3. Statt der Länge soll der Druckverlust der Leitung klein werden. Was ändert sich an der Pipeline?

## Praktikum: eine Leitung verlegen

### Aufgabe 1: Der Fall aus der Theorie

Legen Sie `w12/leitung.py` mit der Szene ohne Stecker, `leitung`, `verletzung` und `ziel` von den Folien an und lassen Sie Nelder-Mead aus (110, 70) und (110, −70) sowie Differential Evolution laufen.

*Prüfen:* `ziel` für den Zwischenpunkt (100, 45) ergibt 255,9. Optima 252,5 mm und 270,4 mm, Differential Evolution 252,5 mm.

Ausgaben unter `if __name__ == "__main__":` (Einheit 7), Start mit `uv run python -m w12.leitung`.

### Aufgabe 2: Der Biegeradius

1. Schreiben Sie `radius_min(e)`: den kleinsten Krümmungsradius der Kurve. *Prüfen:* oben 42,4 mm, unten 15,3 mm für die beiden Optima aus Aufgabe 1.
2. Nehmen Sie den fehlenden Radius zu `R_MIN = 30.0` als zweite Verletzung in `ziel` auf.
3. Optimieren Sie neu von (110, 70) und von (110, −70). Welche Nebenbedingung ist jeweils aktiv, welche hat Luft? Ist jedes Ergebnis brauchbar?

*Hinweis:* `np.linspace(0, 1, 200)` liefert 200 Stellen von Anfang bis Ende. `curvatures` erwartet eine Liste: `list(...)`.

### Aufgabe 3: Die Leitung bleibt im Gehäuse

Oberhalb des Geräts liegt eine Gehäusewand bei $y = 50$ mm. Die Mittellinie soll 10 mm Abstand zur Wand halten, also bei $y \le 40$ mm bleiben. Den Biegeradius lassen Sie hier weg.

1. Überlegen Sie ein stetiges Maß dafür, wie weit eine Leitung aus dem erlaubten Bereich herausragt. Es soll 0 sein, wenn sie ganz drin liegt.
2. Setzen Sie es mit dem Kernel um und nehmen Sie es in `ziel` auf.
3. Optimieren Sie mit Differential Evolution. Was ändert sich gegenüber Aufgabe 1? *Prüfen:* 270,4 mm, Abstand zum Gerät 10,0 mm.
4. Starten Sie Nelder-Mead von (110, 70). Ist das Ergebnis brauchbar, und warum findet Nelder-Mead nichts Besseres?
5. Wäre das Optimum aus 3. mit dem Biegeradius aus Aufgabe 2 zulässig?

*Hinweis:* Den erlaubten Bereich können Sie als Quader modellieren.

### Aufgabe 4: Die Leitung im Raum

Ohne Gehäuse. Anschluss B liegt höher, `B = cq.Vector(240, 20, 60)`. Ein Querträger kommt hinzu: `cf.box(20, 200, 20).moved(x=180, z=30)`.

1. Schreiben Sie `leitung3d(p)` mit zwei Zwischenpunkten im Raum: `p` hat sechs Werte.
2. Der Abstand gilt für Gerät und Träger, der Biegeradius wie in Aufgabe 2.
3. Optimieren Sie mit Differential Evolution (`seed=1, tol=1e-8, polish=False, maxiter=80`, Laufzeit etwa 6 min), Grenzen x: 20 bis 220, y: −100 bis 100, z: 0 bis 100 für beide Punkte. *Prüfen:* 257,5 mm, Abstand 10,0 mm, Biegeradius 34 mm.
4. Prüfen Sie das Ergebnis am Modell und exportieren Sie Rohr, Gerät und Träger als STEP.

*Hinweis:* `cq.Vector(*p[0:3])` packt die ersten drei Werte aus, wie `solve(*condense(...))` in Einheit 11. `verletzung` braucht einen zweiten Parameter für das Hindernis.

### Aufgabe 5: Tests

Schreiben Sie in `tests/test_w12.py` Tests, die zeigen:

1. `ziel` wirft für einen Zwischenpunkt genau auf Anschluss A keine Ausnahme.
2. Ihr Optimum aus Aufgabe 1 hält den Abstand ein, auf 0,001 mm genau.
3. Ihr Maß aus Aufgabe 3 ist 0 für eine Leitung im Gehäuse und wächst, je weiter eine Leitung herausragt.

## Abschluss

### Leseauftrag

- **Leseauftrag:** Buch Kapitel 12
- `w12/` und `tests/test_w12.py` committet und gepusht, CI grün
