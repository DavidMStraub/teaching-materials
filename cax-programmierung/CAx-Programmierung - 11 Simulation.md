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
11. **Simulation**
12. Optimierung

## Simulation

- **Vom Modell zum Netz:** aus einem parametrischen CadQuery-Modell ein Volumennetz mit benannten Flächen erzeugen
- **FEM mit Python:** das Netz mit Open-Source-Werkzeugen rechnen und das Ergebnis prüfen
- Dafür die Grundlagen der **Finite-Elemente-Methode** (*finite element method*, FEM)

*Durchgängiges Beispiel:* ein Kragbalken aus Stahl, den Einheit 12 leichter macht.

### Das Ziel: eine Pipeline in einem Skript

![w:1100](assets/fem_pipeline.svg)

- Jeder Schritt ist Open Source und wird aus Python aufgerufen.
- Ändert sich ein Parameter, läuft die ganze Pipeline neu, ohne Export und ohne Lasten von Hand neu zuzuweisen.

### Einstieg: Wie stark biegt sich der Balken?

![bg right:40% 98%](assets/kragbalken_setup.svg)

Stahl, 120 × 20 × 8 mm, an einem Ende fest eingespannt, am anderen 200 N nach unten.

Ein FEM-Programm zeigt ein Farbbild und eine Zahl.

**Woran erkennen Sie, ob die Zahl stimmt?**

### Erinnerung: Warum nicht STL?

In Einheit 10 haben Sie die Endplatte als STL für den Drucker exportiert.

**Ein FEM-Programm kann mit dieser Datei nicht rechnen. Nennen Sie mindestens zwei Gründe.**

## Theorie A: vom Modell zum Netz

### STL-Netz und FEM-Netz

![w:680](assets/stl_vs_fem.png)

| | STL (Einheit 10) | FEM-Netz |
|---|---|---|
| füllt | nur die **Oberfläche** | das ganze **Volumen** |
| Element | Dreieck | Tetraeder |
| Größe | fein nur an Rundungen | gleichmäßig, wo nötig feiner |
| Flächen | keine Namen | benannte Flächen für Lager und Last |

### Warum zerlegen?

- Durchbiegung, Spannung, Temperatur gehorchen einer **Differentialgleichung**.
- Für einen geraden Balken lässt sich die Gleichung von Hand lösen, für ein Teil mit Bohrungen und Rundungen nicht.
- **FEM:** das Volumen in **Elemente** zerlegen, die an **Knoten** (*nodes*) zusammenhängen.
- In jedem Element ist die Lösung eine einfache **Ansatzfunktion** (*shape function*), festgelegt durch die unbekannten Werte an den Knoten.
- Ist die Differentialgleichung **linear** und **zeitunabhängig**, entsteht daraus ein lineares Gleichungssystem für die Knotenwerte:

$$K\,\mathbf{u} = \mathbf{f}$$

### Ein Federmodell

![w:800](assets/fem_federn.svg)

- Ein Zugstab gehorcht $EA\,u'' = 0$ ($E$: Elastizitätsmodul, $A$: Querschnitt). In Stücke der Länge $l$ zerlegt, mit linearer Ansatzfunktion, wird jedes Stück eine Feder mit $k = EA/l$.
- Zwei Elemente, drei Knoten. Jeder Knoten hat eine Unbekannte: seine Verschiebung $u_i$.

**Feder 1 ist um $u_1 - u_0$ gedehnt. Welche Kraft hat sie?**

### Gleichgewicht an jedem Knoten

Eine Feder zwischen Knoten $i$ und $j$, in Matrixform: ihre **Elementmatrix**

$$k\begin{pmatrix}1 & -1\\ -1 & 1\end{pmatrix}\begin{pmatrix}u_i\\ u_j\end{pmatrix} = \begin{pmatrix}f_i\\ f_j\end{pmatrix}$$

$f_i$, $f_j$: die Kräfte, die von außen an den Knoten angreifen.

**Knoten 1 gehört zu beiden Federn, von außen greift dort nichts an. Wie lautet das Kräftegleichgewicht an Knoten 1?**

### Die Gesamtmatrix

$$\begin{pmatrix}200 & -200 & 0\\ -200 & 300 & -100\\ 0 & -100 & 100\end{pmatrix}\begin{pmatrix}u_0\\ u_1\\ u_2\end{pmatrix} = \begin{pmatrix}f_0\\ 0\\ 200\end{pmatrix}$$

- **Assemblierung** (*assembly*, nicht die Baugruppe aus Einheit 9): Jede Elementmatrix wird an den Stellen ihrer Knoten addiert. An Knoten 1: $200 + 100$.
- $f_0$ ist die Kraft, mit der die Wand hält. Sie ist unbekannt.
- $K$ heißt **Steifigkeitsmatrix** (*stiffness matrix*), die $u_i$ sind die **Freiheitsgrade** (*degrees of freedom*, DOF).

**Ich gebe dieses System an NumPy. Was erwarten Sie?**

### Einspannen und lösen

- Jede Zeile von $K$ summiert sich zu null: $K$ ist singulär. Ohne Wand verschiebt sich die ganze Kette, ohne dass eine Feder gedehnt wird.
- Die Wand gibt $u_0 = 0$ vor. Zeile 0 und Spalte 0 fallen weg, mit ihnen das unbekannte $f_0$:

```python
import numpy as np

K = np.array([[ 200, -200,    0],
              [-200,  300, -100],
              [   0, -100,  100]])
f = np.array([0, 0, 200])               # f[0] wird gleich gestrichen

u = np.linalg.solve(K[1:, 1:], f[1:])   # Zeile und Spalte 0 gestrichen
print(u)                                # [1. 3.]
```

### Vom Federmodell zum Volumen

| | Federn | Balken |
|---|---|---|
| Element | Feder | Tetraeder |
| Freiheitsgrade je Knoten | 1 | 3 ($u_x$, $u_y$, $u_z$) |
| Elementmatrix aus | $k$ | Geometrie, $E$, $\nu$ |
| Größe von $K$ | 3 × 3 | einige Tausend × einige Tausend |

- $\nu$: **Querkontraktionszahl** (*Poisson's ratio*), für Stahl 0,3.
- Ansatzfunktion im Tetraeder: **P1** linear, Knoten nur an den Ecken. **P2** quadratisch, zusätzlich Knoten auf den Kantenmitten.

### Randbedingungen

**Randbedingung** (*boundary condition*): was an einer Fläche vorgegeben ist.

| vorgegeben | Beispiel | in $K\mathbf{u}=\mathbf{f}$ |
|---|---|---|
| Verschiebung | Einspannung: $u_x = u_y = u_z = 0$ | Zeilen und Spalten streichen |
| Kraft | 200 N auf der Stirnfläche | Einträge in $\mathbf{f}$ |

Randbedingungen gehören zu **Flächen**. Das Netz muss also wissen, welche Elemente auf welcher CAD-Fläche liegen.

**Der echte Balken ist mit zwei Schrauben befestigt. Ist „alles fest auf der ganzen Stirnfläche“ steifer oder weicher als die Wirklichkeit?**

### Linear und statisch

$K\mathbf{u} = \mathbf{f}$ in einem Schritt gilt nur unter zwei Annahmen:

- **linear:** Spannung proportional zur Dehnung, kleine Verformungen
- **statisch:** Last aufgebracht und gehalten, keine Trägheit

Das Programm prüft keine der beiden.

**Welche Fälle passen? Ein verschraubter Halter unter seinem Gewicht. Ein Gehäuse, das aus 1 m Höhe fällt. Eine Gummidichtung, auf die Hälfte zusammengedrückt.**

### Das Modell als Funktion

```python
from cadquery import func as cf

def balken(L: float = 120.0, b: float = 20.0, h: float = 8.0,
           loch_d: float | None = None) -> cf.Shape:
    """Kragbalken, Einspannung bei x = -L/2. Optional eine Bohrung
    15 mm von der Einspannung."""
    teil = cf.box(L, b, h)
    if loch_d is not None:
        loch = cf.cylinder(d=loch_d, h=h + 2).moved(x=-L / 2 + 15, z=-1)
        teil = teil - loch
    return teil
```

- Der erste Schritt der Pipeline: ein parametrisches Modell wie in den Einheiten 3 bis 10.
- `cf.box` liegt in x und y mittig um den Ursprung, in z von 0 bis h. Die Stirnflächen liegen bei $x = \pm L/2$.

### Gmsh und cadgmsh

- **Gmsh**: Open-Source-Netzgenerator, ein Standardwerkzeug in Forschung und Lehre. Netze in 1D, 2D und 3D, wählbare Algorithmen, Elementgröße ortsabhängig steuerbar, Elemente höherer Ordnung.
- Geometrie über **OCCT**, denselben Kernel wie CadQuery: Das Modell kommt als exaktes B-Rep an.
- **Physikalische Gruppen** (*physical groups*) sind ein Begriff aus Gmsh: Teile der Geometrie mit Namen, die mit dem Netz gespeichert werden.
- **cadgmsh** ist ein kleines Hilfspaket von mir: CadQuery-Form direkt übergeben, Gruppen aus CAD-Flächen, Ergebnis als `meshio.Mesh`. Weitere Einstellungen sind Gmsh-Optionen, `options={...}` reicht sie durch.

### Das Volumennetz mit cadgmsh

```python
import cadgmsh
from skfem import MeshTet
from skfem.io.meshio import from_meshio

def vernetze(teil: cf.Shape, lc: float, options: dict | None = None) -> MeshTet:
    netz = cadgmsh.mesh(teil, dim=3, lc=lc, options=options,
                        physical={"fest": teil.faces("<X"),
                                  "last": teil.faces(">X")})
    return from_meshio(netz)

mesh = vernetze(balken(), lc=4.0)
```

- `dim=3`: Tetraeder im Volumen. `lc`: größte Elementgröße in mm.
- `physical` gibt CAD-Flächen einen Namen. `from_meshio` macht daraus ein Netz für `scikit-fem`.
- `options`: weitere Gmsh-Einstellungen, gleich mehr dazu. `None` heißt: keine.

### Das Netz ansehen

```python
import pyvista as pv
from skfem.io.meshio import to_meshio

print(mesh.nvertices)                # Anzahl der Knoten
pv.from_meshio(to_meshio(mesh)).plot(show_edges=True, color="lightgray")
```

- **PyVista** zeigt das Netz mit allen Elementkanten an.
- Den Rückgabewert von `cadgmsh.mesh` nicht direkt an PyVista geben: `pv.from_meshio` löscht darin die benannten Flächen.

**Was ändert sich, wenn `lc` von 4 auf 2 sinkt? Wie viele Knoten erwarten Sie ungefähr?**

### Benannte Flächen

```python
print(mesh.boundaries.keys())                  # fest, last
facetten = mesh.boundaries["fest"]             # Nummern der Dreiecke auf der Fläche
x = mesh.p[0, mesh.facets[:, facetten]]        # x-Koordinaten ihrer Knoten
print(x.min(), x.max())                        # -60.0 -60.0
```

- Aus jeder physikalischen Gruppe wird eine Gruppe von Dreiecken auf dem Rand des Netzes.
- Später setzt die Rechnung genau dort Einspannung und Last an.

**Sie ändern `L` auf 150. Liegen „fest“ und „last“ noch richtig? Was müssten Sie ändern, wenn die Gruppen fest an Koordinaten hingen?**

### Die Bohrung als Gruppe

Die Bohrung soll eine eigene Gruppe bekommen, zum Beispiel für eine Schraubenlast oder ein feineres Netz:

```python
teil = balken(loch_d=6)
bohrung = teil.faces("%CYLINDER")
```

**Der Balken bekommt später Rundungen an den vier Längskanten. Was liefert `teil.faces("%CYLINDER")` dann?**

### Selektoren mit Lage

Mit Rundungen liefert `"%CYLINDER"` fünf Flächen: die Bohrung und vier Rundungen. Die Gruppe wäre falsch, ohne Fehlermeldung.

```python
def bohrungsflaechen(teil: cf.Shape, x_loch: float) -> list[cf.Shape]:
    """Zylinderflächen, deren Mitte bei x_loch liegt."""
    gefunden = []
    for flaeche in teil.faces("%CYLINDER").Faces():
        if abs(flaeche.Center().x - x_loch) < 0.01:
            gefunden.append(flaeche)
    return gefunden
```

- Typ und Lage zusammen: Das Muster kennen Sie von `zu_kleine_loecher` aus Einheit 10.
- `physical` nimmt auch eine Liste von Flächen.

### Wie fein wird das Netz?

| Argument von `cadgmsh.mesh` | Wirkung |
|---|---|
| `lc` | größte Elementgröße, überall |
| `lc_min` | kleinste Elementgröße |
| `options={"Mesh.MeshSizeFromCurvature": 12}` | feiner an Rundungen: etwa 12 Elemente je Vollkreis |

Balken mit Bohrung, `lc=4`: 658 Knoten. Mit Krümmung: 798 Knoten, die zusätzlichen sitzen an der Bohrung.

**Was passiert mit Krümmung, wenn der Balken an den vier Längskanten Rundungen mit r = 1 mm bekommt?**

### Vereinfachen für die Rechnung

| Balken mit Bohrung, `lc=4`, mit Krümmung | Knoten | Zeit fürs Netz |
|---|---|---|
| ohne Rundungen | 798 | 0,2 s |
| Rundungen r = 1 mm | 82 705 | 8 s |
| Rundungen r = 0,5 mm | 536 844 | 100 s |

- Kleine Rundungen und Fasen brauchen viele kleine Elemente, ändern die Durchbiegung aber kaum.
- **Vereinfachen** (*defeaturing*): sie für die Rechnung weglassen.
- Im parametrischen Modell ist das ein Parameter, etwa `r: float | None`. Für die FEM: `r=None`.

## Praktikum A: Modell und Netz

### Installation: drei neue Pakete

Im Projektordner:

```bash
uv add cadgmsh scikit-fem pyvista
```

- `uv add` trägt die Pakete in `pyproject.toml` ein, legt die Versionen in `uv.lock` fest und installiert sie. Gmsh und meshio kommen automatisch mit.
- **Beide Dateien committen:** Die CI installiert mit `uv sync --locked` nur, was in `uv.lock` steht.
- **Nur Linux:** Gmsh braucht einige Systembibliotheken, unter Debian/Ubuntu:
  `sudo apt install libglu1-mesa libxcursor1 libxft2 libxinerama1`

Prüfen:

```bash
uv run python -c "import cadgmsh, skfem, pyvista; print('ok')"
```

### Aufgabe 1: Die ersten zwei Schritte

Legen Sie `w11/fem_balken.py` an.

1. Schreiben Sie `balken(...)` und `vernetze(teil, lc)` wie auf den Folien.
2. Sehen Sie sich das Netz für `lc=4.0` an und geben Sie die Anzahl der Knoten aus (*Prüfen:* 589). Anzeige und Ausgaben unter `if __name__ == "__main__":` (Einheit 7), Start mit `uv run python -m w11.fem_balken`.
3. Vernetzen Sie mit `lc=2.0`. Stimmt die Schätzung aus dem Plenum?

### Aufgabe 2: Ein Test für die Gruppen

Schreiben Sie in `tests/test_w11.py` einen Test: Für `L` gleich 120 und 150 liegen alle Knoten der Gruppe „fest“ bei $x = -L/2$ und alle der Gruppe „last“ bei $x = +L/2$.

*Hinweise:* `for L in [120.0, 150.0]:` im Test. Die x-Koordinaten einer Gruppe wie auf der Folie „Benannte Flächen“. Gleitkommazahlen vergleichen: `x == pytest.approx(-L / 2)` (Einheit 7).

### Aufgabe 3: Die Bohrung im Netz

1. Erweitern Sie `vernetze` um eine Gruppe „bohrung“, wenn das Teil eine Bohrung hat. Nehmen Sie `bohrungsflaechen`.
2. Vernetzen Sie `balken(loch_d=6)` mit und ohne `options={"Mesh.MeshSizeFromCurvature": 12}` und sehen Sie sich beide Netze an. *Prüfen:* 658 und 798 Knoten.
3. Ergänzen Sie den Test aus Aufgabe 2: Die Gruppe „bohrung“ ist nicht leer.

*Hinweis:* `vernetze` kennt `L` nicht. Die Bohrung liegt 15 mm hinter der Einspannung: `x_loch = teil.BoundingBox().xmin + 15`. Ob es eine gibt: `len(bohrungsflaechen(teil, x_loch)) > 0`.

*Zusatz:* Ergänzen Sie in `balken` einen Parameter `r` für Rundungen an den Längskanten (`teil.edges("|X")`). Vernetzen Sie mit r = 1 mm, mit und ohne Krümmung. **Nicht** mit 0,5 mm: Das dauert Minuten.

## Theorie B: FEM mit Python

### Die Werkzeuge

| Schritt | hier | Alternativen |
|---|---|---|
| Modell, B-Rep | CadQuery | build123d |
| Vernetzen | Gmsh über `cadgmsh` | Netgen, TetGen |
| Netz austauschen | `meshio` | liest und schreibt `.msh`, `.vtu`, `.inp` … |
| FEM | `scikit-fem` | FEniCSx, SfePy; CalculiX über eine Netzdatei |
| Ansehen | PyVista | ParaView |

- `scikit-fem`: klein, reines Python, Gleichungen direkt im Code. Gut zum Verstehen und für mittlere Probleme.
- FEniCSx: große Modelle, eigene nichtlineare Gleichungen. CalculiX: Kontakt, Plastizität.

### Das Muster in scikit-fem

| Schritt | scikit-fem | bei den Federn |
|---|---|---|
| 1. Netz | `mesh` | drei Knoten, zwei Federn |
| 2. Element | `ElementVector(ElementTetP1())` | eine Feder |
| 3. Basis | `Basis(mesh, element)` | Nummern der Freiheitsgrade |
| 4. Assemblieren | `linear_elasticity(...).assemble(basis)` | $K$ an der Tafel |
| 5. Randbedingungen | `condense(K, f, D=fest)` | `K[1:, 1:]` |
| 6. Lösen | `solve(...)` | `np.linalg.solve` |


### Material und Steifigkeitsmatrix

```python
from skfem import Basis, ElementVector, ElementTetP1, condense, solve
from skfem.models.elasticity import lame_parameters, linear_elasticity

lam, mu = lame_parameters(210e3, 0.3)                # Stahl: E in MPa, ν
basis = Basis(mesh, ElementVector(ElementTetP1()))   # 3 Freiheitsgrade je Knoten
K = linear_elasticity(lam, mu).assemble(basis)
```

- `scikit-fem` rechnet mit den **Lamé-Parametern** $\lambda$ und $\mu$ statt mit $E$ und $\nu$. Beide Paare beschreiben das Hookesche Gesetz in 3D.
- Einheiten: mm, N, MPa. Dann kommt die Verschiebung in mm heraus.

### Last, Einspannung, Lösen

```python
F = 200.0                                                  # N, nach unten
last = basis.get_dofs(mesh.boundaries["last"]).nodal["u^3"]
f = basis.zeros()
f[last] = -F / len(last)                                   # gleich auf die Knoten verteilt

fest = basis.get_dofs(mesh.boundaries["fest"]).all()
u = solve(*condense(K, f, D=fest))   # * gibt alle Rückgabewerte von condense an solve weiter
```

- `get_dofs(...)`: die Freiheitsgrade auf einer benannten Fläche. `"u^3"`: nur die z-Richtung.
- `condense` streicht die festen Freiheitsgrade, wie `K[1:, 1:]` bei den Federn.

### Das Ergebnis ansehen

```python
uz = u[basis.nodal_dofs[2]]          # z-Verschiebung je Knoten
print(uz.min())                      # größte Durchbiegung in mm

ergebnis = pv.from_meshio(to_meshio(mesh, point_data={"uz": uz}))
ergebnis.plot(scalars="uz", show_edges=True)
```

- `basis.nodal_dofs[2]`: die Nummern der z-Freiheitsgrade, ein Eintrag je Knoten.
- `uz.min()`: Die Last zeigt nach unten, die Durchbiegung ist negativ.

### Handrechnung: Euler-Bernoulli

Aus der Technischen Mechanik, für einen schlanken Kragbalken mit Einzelkraft an der Spitze:

$$\delta = \frac{F L^3}{3 E I}, \qquad I = \frac{b\,h^3}{12}$$

```python
E, L, b, h = 210e3, 120.0, 20.0, 8.0
I = b * h**3 / 12
delta_eb = F * L**3 / (3 * E * I)
print(delta_eb)                         # 0,643 mm
```

### Die FEM gegen die Handrechnung

| `lc` | FEM, P1 | Euler-Bernoulli |
|---|---|---|
| 6 | 0,21 mm | 0,64 mm |
| 4 | 0,38 mm | 0,64 mm |
| 3 | 0,41 mm | 0,64 mm |

**Woran kann es liegen? Netz, Last, Einspannung, Element, Formel? Was erwarten Sie, wenn `lc` weiter sinkt?**

### Netzkonvergenz

![bg right:58% 98%](assets/p1_p2_konvergenz.png)

- **Netzkonvergenz**: Das Ergebnis ändert sich beim Verfeinern nicht mehr.
- P1 nähert sich von unten, sehr langsam. Mit 11 500 Knoten fehlen noch 8 %.
- P2 liegt schon beim gröbsten Netz 1 % unter der Handrechnung.

### Warum lineare Elemente zu steif sind

![bg right:35% 90%](assets/fem_locking.svg)

- Bei Biegung werden die Kanten eines kleinen Balkenstücks krumm.
- Ein lineares Element hat nur gerade Kanten. Es verzerrt sich und erzeugt dabei zusätzlichen, falschen Schub.
- Dieser Schub kostet Energie, das Element wirkt zu steif: **Schubversteifung** (*shear locking*).
- Bei P2 können sich die Kanten krümmen, das Element kann Biegung abbilden.

### Quadratische Elemente (P2)

```python
from skfem import ElementTetP2

basis = Basis(mesh, ElementVector(ElementTetP2()))
K = linear_elasticity(lam, mu).assemble(basis)
print(basis.N)                       # Anzahl der Freiheitsgrade
```

| `lc` = 4 | Freiheitsgrade | Durchbiegung |
|---|---|---|
| P1 | 1 767 | 59 % |
| P2 | 10 353 | 99 % |

P2 hat mehr Freiheitsgrade, braucht für dieselbe Genauigkeit bei Biegung aber weniger als P1.

### Die Flächenlast

```python
from skfem import FacetBasis, LinearForm

druck = F / (20 * 8)                # N/mm², Kraft durch Stirnfläche

@LinearForm
def flaechenlast(v, w):              # v[2]: z-Richtung; w wird hier nicht gebraucht
    return -druck * v[2]             # nach unten

f = flaechenlast.assemble(FacetBasis(mesh, basis.elem, facets=mesh.boundaries["last"]))
fest = basis.get_dofs(mesh.boundaries["fest"]).all()
u = solve(*condense(K, f, D=fest))
```

- P2 hat auch Freiheitsgrade auf den Kantenmitten. Die Flächenlast verteilt die Kraft passend auf alle.
- `@LinearForm`: die Last an einem Punkt der Fläche, `assemble` integriert. So ist auch `linear_elasticity` gebaut.

### Die Spannung: von Mises

**Vergleichsspannung nach von Mises** (*von Mises stress*): eine Zahl für den 3D-Spannungszustand, direkt vergleichbar mit der Streckgrenze.

```python
from skfem.models.elasticity import linear_stress, sym_grad

s = linear_stress(lam, mu)(sym_grad(basis.interpolate(u)))
vm = np.sqrt(0.5 * ((s[0, 0] - s[1, 1])**2 + (s[1, 1] - s[2, 2])**2
                    + (s[2, 2] - s[0, 0])**2
                    + 6 * (s[0, 1]**2 + s[1, 2]**2 + s[2, 0]**2)))
vm_el = vm.max(axis=1)               # vm hat mehrere Werte je Element: den größten nehmen
```

`s[i, j]` ist die Spannungskomponente $\sigma_{ij}$, mit 0, 1, 2 für x, y, z.

**Wo im Balken erwarten Sie die größte Spannung? Wie groß ist sie nach der Balkentheorie?**

### Die Spannung im Bild

![w:740](assets/vonmises_kragbalken.png)

```python
ansicht = pv.from_meshio(to_meshio(mesh, cell_data={"vM": [vm_el]}))
ansicht.plot(scalars="vM")
```

- Am größten an der Einspannung, oben und unten. Balkentheorie: $6FL/(b\,h^2) = 112$ MPa. Bild: P2, `lc` = 2.
- In der Mitte der Höhe liegt die **neutrale Faser** (*neutral axis*): dort keine Biegespannung.

### Ergebnisse weitergeben

```python
mesh.save("balken.vtu",
          point_data={"uz": u[basis.nodal_dofs[2]]},
          cell_data={"vM": [vm_el]})
```

- `.vtu` ist das Format von **ParaView**: Schnitte, Verformung überhöht, Werte entlang einer Linie.
- Die Datei enthält Netz und Ergebnis. Sie geht an jemanden, der kein Python hat.

### Die Pipeline als Funktion

```python
def durchbiegung(teil: cf.Shape, lc: float, element=ElementTetP2,
                 F: float = 200.0) -> float:     # element: ElementTetP1 oder ElementTetP2
    """Größte Durchbiegung in mm, Flächenlast auf ">X"."""
    lam, mu = lame_parameters(210e3, 0.3)
    mesh = vernetze(teil, lc)
    basis = Basis(mesh, ElementVector(element()))
    K = linear_elasticity(lam, mu).assemble(basis)
    druck = F / teil.faces(">X").Area()

    @LinearForm                      # eine Form innerhalb der Funktion: kennt druck
    def last(v, w):
        return -druck * v[2]

    f = last.assemble(FacetBasis(mesh, basis.elem, facets=mesh.boundaries["last"]))
    fest = basis.get_dofs(mesh.boundaries["fest"]).all()
    u = solve(*condense(K, f, D=fest))
    return -u[basis.nodal_dofs[2]].min()
```

### Eine Parameterstudie

```python
for h_neu in [6.0, 8.0, 10.0]:
    print(h_neu, durchbiegung(balken(h=h_neu), lc=4.0))
```

- Jeder Durchlauf baut Modell und Netz neu und rechnet.
- Einheit 12 nutzt das: Ein Optimierer ruft eine solche Funktion viele Male auf.

**Wie sollte sich die Durchbiegung zwischen h = 6 und h = 10 ändern?**

### Ein Test gegen die Handrechnung

```python
def test_durchbiegung_gegen_handrechnung():
    I = 20 * 8**3 / 12
    delta_eb = 200 * 120**3 / (3 * 210e3 * I)
    assert abs(durchbiegung(balken(), lc=6.0) / delta_eb - 1) < 0.02
```

- Die Handrechnung ist der **Plausibilitätstest** (*sanity check*) der Simulation, wie `assert` für die Geometrie (Einheiten 7 und 8).
- Ändert jemand Element, Last oder Gruppen, wird der Test rot.

## Praktikum B: rechnen und prüfen

### Aufgabe 4: Die Durchbiegung

1. Rechnen Sie den Balken mit P1 und der Last auf den Knoten. *Prüfen:* bei `lc=4.0` etwa 0,38 mm, wie in der Tabelle.
2. Stellen Sie auf P2 und die Flächenlast um. *Prüfen:* etwa 99 % der Handrechnung.
3. Sehen Sie sich die Verschiebung an.

*Zusatz:* Bilden Sie das Von-Mises-Feld und sehen Sie es sich an.

### Aufgabe 5: Die Pipeline als Funktion, mit Test

1. Schreiben Sie `durchbiegung(teil, lc)` in `w11/fem_balken.py`.
2. Ergänzen Sie in `tests/test_w11.py` den Test gegen die Handrechnung.
3. Mit `element=ElementTetP1` und `lc=4.0` würde der Test rot. Schreiben Sie einen zweiten Test, der genau das belegt: Abweichung größer als 2 %. Wozu ist so ein Test gut?

### Aufgabe 6: Eine Parameterstudie

1. Rechnen Sie `durchbiegung` für h = 6, 8, 10 mm. Skaliert sie wie $1/h^3$?

*Zusatz:*

2. Dasselbe mit `loch_d=6`. Um wie viel Prozent wird der Balken durch die Bohrung weicher?

### Aufgabe 7 *(Zusatz)*: Die Spannung an der Bohrung

1. Rechnen Sie `balken(loch_d=6)` mit P2 und Krümmung. Speichern Sie das Ergebnis als `.vtu` und öffnen Sie es in ParaView.
2. Wo sitzt die größte Spannung? Wie groß ist sie?
3. Rechnen Sie von Hand die Spannung im Restquerschnitt: $M = F \cdot 105$ mm, Breite $b - 6$. Um welchen Faktor liegt die FEM darüber?

*Hinweis:* `durchbiegung` gibt nur eine Zahl zurück. Nehmen Sie den Code der Folien „Quadratische Elemente (P2)“ bis „Ergebnisse weitergeben“, mit `mesh = vernetze(balken(loch_d=6), 4.0, options=...)` und `F = 200.0`.

## Abschluss

### Was nehmen Sie mit?

1. Sie bekommen ein Modell mit 200 kleinen Rundungen zur FEM. Was tun Sie vor dem Vernetzen?
2. Ihr Test gegen die Handrechnung wird nach einer Änderung rot. Wo suchen Sie zuerst?
3. Statt der Durchbiegung interessiert jetzt die Erwärmung. Welche Schritte der Pipeline ändern sich?

### Leseauftrag & Ausblick

- **Leseauftrag:** Buch Kapitel 10, Abschnitt zur Vernetzung für die Simulation, und Kapitel 11
- **Vertiefung:** Dieselbe Pipeline löst mit `laplace` statt `linear_elasticity` ein Wärmeproblem, mit einem Freiheitsgrad je Knoten (Buch Kapitel 11).
- **Nächste Woche:** Optimierung. Der Balken soll so leicht wie möglich werden, ohne zu weit durchzubiegen.
- Bis dahin: `w11/` und `tests/test_w11.py` committet und gepusht, CI grün
