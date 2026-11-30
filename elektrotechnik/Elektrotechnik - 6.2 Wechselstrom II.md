---
marp: true
theme: hm
paginate: true
language: de
footer: Elektrotechnik – Straub
headingDivider: 3
---
# Elektrotechnik – 6. Wechselstrom II

**Luft- und Raumfahrttechnik Bachelor, 1. Semester**

David Straub

## 6. Wechselstrom

1. Sinusgrößen und Effektivwert
2. Zeiger und komplexe Rechnung
3. Impedanz der Grundelemente
4. **Schaltungen mit Impedanzen**
5. **Zeigerdiagramm und Grenzfälle**
6. Leistung
7. Resonanz

### Rückblick: Impedanz

- Komplexer Effektivwert: $\underline{U} = U \, e^{j\varphi_u}$
- Ableiten heißt: Zeiger mal $j\omega$
- Impedanz $\underline{Z} = \frac{\underline{U}}{\underline{I}}$, Admittanz $\underline{Y} = \frac{1}{\underline{Z}}$

| | Widerstand | Spule | Kondensator |
|---|---|---|---|
| $\underline{Z}$ | $R$ | $j\omega L$ | $\frac{1}{j\omega C} = -j \frac{1}{\omega C}$ |
| $\varphi$ | $0$ | $+90°$ | $-90°$ |

![bg right:36% 92%](img/ableitung-jomega.svg)

### Alles aus dem Gleichstrom gilt weiter

Mit komplexen Größen gelten unverändert:

- Ohmsches Gesetz: $\underline{U} = \underline{Z} \cdot \underline{I}$
- Maschenregel: $\sum \underline{U} = 0$, Knotenregel: $\sum \underline{I} = 0$
- Reihenschaltung: Impedanzen addieren, $\underline{Z} = \underline{Z}_1 + \underline{Z}_2$
- Parallelschaltung: Admittanzen addieren, $\underline{Y} = \underline{Y}_1 + \underline{Y}_2$, also $\underline{Z} = \frac{\underline{Z}_1 \underline{Z}_2}{\underline{Z}_1 + \underline{Z}_2}$
- Spannungsteiler: $\frac{\underline{U}_2}{\underline{U}} = \frac{\underline{Z}_2}{\underline{Z}_1 + \underline{Z}_2}$

### 🗳️ Spannungen messen

Ein Widerstand und eine Spule liegen in Reihe an einer Wechselspannung. Ein Multimeter zeigt am Widerstand $6 \, \text{V}$ und an der Spule $8 \, \text{V}$.

Was zeigt es an der Quelle?

A) $2 \, \text{V}$

B) $10 \, \text{V}$

C) $14 \, \text{V}$

D) Das hängt vom Zeitpunkt der Messung ab.

![bg right:40% 92%](img/pi-rl-messung.svg)

### Reihenschaltung von R und L

Derselbe Strom $\underline{I}$ fließt durch beide Bauteile:

$$\underline{U} = \underline{U}_R + \underline{U}_L = (R + j\omega L) \cdot \underline{I}$$

$$\underline{Z} = R + j\omega L$$

Betrag $Z = \sqrt{R^2 + (\omega L)^2}$, Winkel $\varphi = \arctan\frac{\omega L}{R}$

- $\underline{U}_R$ in Phase mit $\underline{I}$, $\underline{U}_L$ um $90°$ voraus
- Die Beträge addieren sich wie Katheten: $U = \sqrt{U_R^2 + U_L^2}$

Kirchhoff gilt für die komplexen Größen, **nicht** für die Effektivwerte allein.

![bg right:48% 95%](img/rl-reihe.svg)

### Zeigerdiagramm zeichnen

1. **Bezugszeiger** waagrecht legen: die Größe, die alle Bauteile gemeinsam haben
   - Reihenschaltung: der Strom $\underline{I}$
   - Parallelschaltung: die Spannung $\underline{U}$
2. Teilzeiger mit der richtigen Phase dazu zeichnen
3. Zeiger **aneinanderhängen** (Maschen- oder Knotenregel)
4. Summenzeiger vom Ursprung zur letzten Spitze

**Maßstab** für Spannungen und Ströme getrennt wählen und an die Achsen schreiben.

Sind die komplexen Werte schon berechnet, trägt man sie direkt in die Re-Im-Ebene ein. Den Bezugszeiger wählt man nur beim Konstruieren ohne Rechnung.

![bg right:40% 92%](img/zeiger-methode.svg)

### Parallelschaltung von R und C

Dieselbe Spannung $\underline{U}$ liegt an beiden Bauteilen:

$$\underline{I} = \underline{I}_R + \underline{I}_C = \left( \frac{1}{R} + j\omega C \right) \cdot \underline{U}$$

$$\underline{Y} = \frac{1}{R} + j\omega C$$

- $\underline{U}$ ist der Bezugszeiger.
- $\underline{I}_R$ in Phase mit $\underline{U}$, $\underline{I}_C$ um $90°$ voraus
- Der Gesamtstrom eilt der Spannung voraus.

![bg right:52% 95%](img/rc-parallel-zeiger.svg)

### Impedanzcharakteristik

Wie verhält sich ein Zweipol bei einer bestimmten Frequenz?

| $\text{Im}\,\underline{Z}$ | $\varphi$ | Charakteristik | Wer eilt vor? |
|---|---|---|---|
| $> 0$ | $> 0$ | **induktiv** | Spannung |
| $< 0$ | $< 0$ | **kapazitiv** | Strom |
| $= 0$ | $= 0$ | **ohmsch** | keiner |

Zur Begründung genügt das **Vorzeichen** von $\text{Im}\,\underline{Z}$.

Achtung: $\text{Im}\,\underline{Y}$ hat das umgekehrte Vorzeichen.

### 🗳️ Welche Charakteristik?

An einem unbekannten Zweipol liegt $\underline{U} = 10 \, \text{V} \cdot e^{j0}$. Er nimmt den Strom $\underline{I} = (1 + j) \, \text{A}$ auf.

Wie verhält sich der Zweipol?

A) induktiv

B) kapazitiv

C) ohmsch

D) Aus $\underline{U}$ und $\underline{I}$ allein nicht bestimmbar.

### 📝 Aufgabe 20: RL-Reihenschaltung

Ohne Taschenrechner, $\arctan \frac{3}{4} \approx 37°$.

$R = 40 \, \Omega$ und eine Spule mit $\omega L = 30 \, \Omega$ liegen in Reihe an $\underline{U} = 10 \, \text{V} \cdot e^{j0}$.

a) Berechnen Sie $\underline{Z}$ in Komponenten- und Polarform.

b) Berechnen Sie $\underline{I}$, $\underline{U}_R$ und $\underline{U}_L$.

c) Zeichnen Sie das Zeigerdiagramm mit $\underline{U}$, $\underline{I}$, $\underline{U}_R$ und $\underline{U}_L$ (Achsen skalieren).

d) Geben Sie Effektivwert $I$, Amplitude $\hat{I}$ und Nullphasenwinkel $\varphi_i$ des Stroms an.

![bg right:36% 92%](img/rl-reihe.svg)

## 6. Wechselstrom

1. Sinusgrößen und Effektivwert
2. Zeiger und komplexe Rechnung
3. Impedanz der Grundelemente
4. **Schaltungen mit Impedanzen**
5. **Zeigerdiagramm und Grenzfälle**
6. Leistung
7. Resonanz

### Gemischte Schaltungen

Vorgehen wie beim Gleichstrom:

1. Impedanzen aller Bauteile berechnen
2. Von innen nach außen zusammenfassen: Reihe $\underline{Z}$ addieren, parallel $\underline{Y}$ addieren
3. Gesamtstrom $\underline{I} = \frac{\underline{U}}{\underline{Z}_\text{ges}}$
4. Rückwärts: Teilspannungen mit $\underline{U} = \underline{Z} \, \underline{I}$, Teilströme mit $\underline{I} = \frac{\underline{U}}{\underline{Z}}$

**Probe:** Maschen- und Knotenregel mit den komplexen Ergebnissen

Faustregel: Addieren in Komponentenform, Multiplizieren und Dividieren in Polarform

### Komplexer Spannungsteiler: RC-Glied

$$\frac{\underline{U}_a}{\underline{U}_e} = \frac{\frac{1}{j\omega C}}{R + \frac{1}{j\omega C}} = \frac{1}{1 + j\omega R C}$$

Gilt unbelastet, also ohne Last am Ausgang. Das Verhältnis hängt von der Frequenz ab.

**Beispiel:** $\omega R C = 1$

$$\frac{\underline{U}_a}{\underline{U}_e} = \frac{1}{1 + j} = \frac{1 - j}{2} = \frac{1}{\sqrt{2}} \, e^{-j45°}$$

Der Ausgang ist um den Faktor $\sqrt{2}$ kleiner und läuft $45°$ hinterher.

![bg right:38% 92%](img/rc-tiefpass.svg)

### Grenzfälle $\omega \to 0$ und $\omega \to \infty$

| | $\omega \to 0$ (Gleichstrom) | $\omega \to \infty$ |
|---|---|---|
| Spule, $Z_L = \omega L$ | Kurzschluss | Unterbrechung |
| Kondensator, $Z_C = \frac{1}{\omega C}$ | Unterbrechung | Kurzschluss |

**Vorgehen:** Schaltung für jeden Grenzfall neu zeichnen, Bauteile ersetzen, Ergebnis ablesen.

RC-Glied: $\omega \to 0$: $\underline{U}_a = \underline{U}_e$, $\quad \omega \to \infty$: $\underline{U}_a = 0$

Tiefe Frequenzen kommen durch, hohe nicht: **Tiefpass** (*low-pass filter*)

R und C vertauscht: hohe Frequenzen kommen durch, **Hochpass** (*high-pass filter*)

![bg right:38% 98%](img/tiefpass-grenzfaelle.svg)

### 🗳️ Grenzfall

Die Frequenz wird sehr groß: $\omega \to \infty$.

Welche Ausgangsspannung stellt sich ein?

A) $\underline{U}_a = \underline{U}_e$

B) $\underline{U}_a = 0$

C) $\underline{U}_a = \frac{1}{2} \underline{U}_e$

D) $\underline{U}_a = \frac{1}{\sqrt{2}} \underline{U}_e$

![bg right:42% 92%](img/pi-lr-grenzfall.svg)

### 📝 Aufgabe 21: Gemischte Schaltung

Ohne Taschenrechner. $\underline{U} = 10 \, \text{V} \cdot e^{j0}$, $R_1 = 10 \, \Omega$, $R_2 = 20 \, \Omega$, $\frac{1}{\omega C} = 20 \, \Omega$

a) Berechnen Sie $\underline{Z}_\text{ges}$ in Komponentenform. Welche Charakteristik hat die Schaltung (Begründung)?

b) Berechnen Sie $\underline{I}$, $\underline{U}_{R1}$ und $\underline{U}_p$.

c) Berechnen Sie $\underline{I}_{R2}$ und $\underline{I}_C$. Prüfen Sie die Knotenregel.

d) Zeichnen Sie $\underline{U}$, $\underline{U}_{R1}$, $\underline{U}_p$ und $\underline{I}$ als Effektivwertzeiger (Achsen skalieren).

e) Geben Sie $\underline{Z}_\text{ges}$ für $\omega \to 0$ und $\omega \to \infty$ an.

![bg right:40% 95%](img/aufgabe-gemischt.svg)

### Zusammenfassung

- Ohm, Kirchhoff, Reihe, parallel, Teiler: alles gilt mit **komplexen** Größen, nicht mit Effektivwerten.
- **Zeigerdiagramm:** gemeinsame Größe als Bezug (Reihe: $\underline{I}$, parallel: $\underline{U}$), Zeiger aneinanderhängen
- **Impedanzcharakteristik:** Vorzeichen von $\text{Im}\,\underline{Z}$; positiv induktiv, negativ kapazitiv
- **Grenzfälle:** Spule bei $\omega \to 0$ Kurzschluss, bei $\omega \to \infty$ Unterbrechung; Kondensator umgekehrt
- **Komplexer Teiler:** Das Verhältnis $\frac{\underline{U}_a}{\underline{U}_e}$ hängt von $\omega$ ab, daraus werden Filter.
