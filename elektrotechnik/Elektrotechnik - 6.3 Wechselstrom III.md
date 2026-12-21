---
marp: true
theme: hm
paginate: true
language: de
footer: Elektrotechnik – Straub
headingDivider: 3
---
# Elektrotechnik – 6. Wechselstrom III

**Luft- und Raumfahrttechnik Bachelor, 1. Semester**

David Straub

## 6. Wechselstrom

1. Sinusgrößen und Effektivwert
2. Zeiger und komplexe Rechnung
3. Impedanz der Grundelemente
4. Schaltungen mit Impedanzen
5. Zeigerdiagramm und Grenzfälle
6. **Leistung**
7. **Resonanz**

### 🗳️ Leistung an der Spule

Eine ideale Spule liegt an $U = 230 \, \text{V}$ und nimmt $I = 1 \, \text{A}$ auf (Effektivwerte).

Welche Leistung nimmt sie im Mittel auf?

A) $230 \, \text{W}$

B) $163 \, \text{W}$

C) $115 \, \text{W}$

D) $0 \, \text{W}$

![bg right:30% 85%](img/pi-spule-frequenz.svg)

### Leistung am Widerstand und an der Spule

Momentanleistung $p(t) = u(t) \cdot i(t)$

**Widerstand:** $u$ und $i$ in Phase, $p \geq 0$

$$P = \overline{p} = U I$$

**Spule:** $u$ und $i$ um $90°$ verschoben

- $p > 0$: Die Spule nimmt Energie auf, das Feld baut sich auf.
- $p < 0$: Das Feld baut sich ab, die Spule gibt die Energie zurück.
- $p$ schwingt mit der Amplitude $U I$ um null: $P = 0$. Die Energie **pendelt**.

![bg right:42% 95%](img/leistung-r-l.svg)

### Leistung am Kondensator

Auch hier: $90°$ verschoben, $P = 0$, die Energie pendelt.

An derselben Spannung hat $p$ das **umgekehrte Vorzeichen** wie bei der Spule:

- Der Kondensator nimmt Energie auf, während die Spule Energie abgibt.
- Eine Viertelperiode später ist es umgekehrt.

![bg right:42% 95%](img/leistung-spule-kondensator.svg)

### 🗳️ Widerstand und Spule in Reihe

Ein Multimeter zeigt die Effektivwerte im Bild an.

Welche Leistung nimmt die Schaltung im Mittel auf?

A) $2 \, \text{W}$

B) $1{,}6 \, \text{W}$

C) $1{,}2 \, \text{W}$

D) $2{,}8 \, \text{W}$

![bg right:42% 92%](img/pi-rl-leistung.svg)

### Leistung an R und L in Reihe

Beide werden vom selben Strom $I = 0{,}2 \, \text{A}$ durchflossen.

**Widerstand:** setzt Energie um, im Mittel

$$U_R \cdot I = 8 \, \text{V} \cdot 0{,}2 \, \text{A} = 1{,}6 \, \text{W}$$

**Spule:** Energie pendelt, Mittelwert null, Amplitude

$$U_L \cdot I = 6 \, \text{V} \cdot 0{,}2 \, \text{A} = 1{,}2 \, \text{W}$$

**Zusammen:** Mittelwert $1{,}6 \, \text{W}$, zeitweise fließt Energie zur Quelle zurück.

![bg right:42% 95%](img/momentanleistung.svg)

### Interaktiv: Energiefluss am Motor

Ein Motor verhält sich wie R und L in Reihe.

**Interaktiv:** [Wirk-, Blind- und Scheinleistung](https://davidstraub.de/teaching-apps/ac-power/)

1. Wann fließt Energie ins Netz zurück?
2. Zerlegen Sie $p(t)$ in den umgesetzten und den pendelnden Anteil. Welchen Mittelwert hat jeder Anteil?
3. Vergrößern Sie die Phasenverschiebung $\varphi$ bei gleichem Strom. Wie ändern sich die beiden Anteile?

### Wirkleistung und Blindleistung

**Wirkleistung** (*active power*): Mittelwert von $p$, wird umgesetzt

$$P = U_R \, I = U I \cos\varphi \qquad [P] = \text{W}$$

**Blindleistung** (*reactive power*): Amplitude des pendelnden Anteils

$$Q = U_L \, I = U I \sin\varphi \qquad [Q] = \text{var}$$

- $P = U I \cos\varphi$ und $Q = U I \sin\varphi$ gelten für jeden Zweipol mit $\varphi = \varphi_u - \varphi_i$.
- Spule: $Q > 0$, Kondensator: $Q < 0$

![bg right:36% 92%](img/spannungsdreieck.svg)

### Scheinleistung

**Scheinleistung** (*apparent power*): Spannung mal Strom, ohne Rücksicht auf die Phase

$$S = U I = 10 \, \text{V} \cdot 0{,}2 \, \text{A} = 2 \, \text{VA} \qquad [S] = \text{VA}$$

Quelle und Leitung müssen für den ganzen Strom $I$ ausgelegt sein.

$$S = \sqrt{P^2 + Q^2}$$

**Leistungsfaktor** (*power factor*): Anteil, der umgesetzt wird

$$\cos\varphi = \frac{P}{S} = \frac{1{,}6 \, \text{W}}{2 \, \text{VA}} = 0{,}8$$

![bg right:36% 92%](img/leistungsdreieck-reell.svg)

### Komplexe Scheinleistung

$P$ und $Q$ in einer komplexen Zahl: $\underline{S} = P + jQ = S \, e^{j\varphi}$

$$\underline{S} = \underline{U} \cdot \underline{I}^* = U e^{j\varphi_u} \cdot I e^{-j\varphi_i} = U I \, e^{j(\varphi_u - \varphi_i)}$$

Mit dem konjugierten Strom $\underline{I}^*$ werden die Winkel **subtrahiert**.

Mit $\underline{U} = \underline{Z} \, \underline{I}$ und $\underline{I} \cdot \underline{I}^* = I^2$:

$$\underline{S} = \underline{Z} \, I^2$$

$Q$ hat dasselbe Vorzeichen wie $\text{Im}\,\underline{Z}$: $Q > 0$ induktiv, $Q < 0$ kapazitiv

![bg right:34% 92%](img/leistungsdreieck.svg)

### 🗳️ Scheinleistung berechnen

An einem Zweipol liegt $\underline{U} = 10 \, \text{V} \cdot e^{j0}$, es fließt $\underline{I} = (1 - j) \, \text{A}$.

Wie groß ist $\underline{S}$?

A) $(10 + j10) \, \text{VA}$

B) $(10 - j10) \, \text{VA}$

C) $10 \, \text{VA}$

D) $14{,}1 \, \text{VA}$

### Strom aus der Scheinleistung

Gegeben: $\underline{S}$ und $\underline{U}$, gesucht: $\underline{I}$

$$\underline{S} = \underline{U} \cdot \underline{I}^* \quad\Rightarrow\quad \underline{I}^* = \frac{\underline{S}}{\underline{U}} \quad\Rightarrow\quad \underline{I} = \left( \frac{\underline{S}}{\underline{U}} \right)^*$$

**Beispiel:** $\underline{U} = 10j \, \text{V}$, $\underline{S} = (20 + 10j) \, \text{VA}$

$$\underline{I}^* = \frac{20 + 10j}{10j} \, \text{A} = (1 - 2j) \, \text{A} \quad\Rightarrow\quad \underline{I} = (1 + 2j) \, \text{A}$$

### 🗳️ Strom im Verbraucher

Parallel zu einem Motor wird ein passender Kondensator geschaltet. Er gleicht die Blindleistung des Motors vollständig aus.

Was passiert mit dem Strom **durch den Motor**?

A) Er steigt.

B) Er bleibt gleich.

C) Er sinkt auf $\frac{P}{U}$.

D) Er wird null.

![bg right:40% 92%](img/kompensation.svg)

### Blindleistungskompensation

**Kompensation** (*power factor correction*): Kondensator **parallel** zum induktiven Verbraucher

- Verbraucher: gleiche Spannung, gleicher Strom, gleiches $P$
- Kondensator: $Q_C = -Q$. Die Blindleistung pendelt zwischen Spule und Kondensator.
- Netz: $S = P$, der Netzstrom sinkt von $\frac{S}{U}$ auf $\frac{P}{U}$.

**Bemessung:** Am Kondensator liegt $U$, durch ihn fließt $I_C = \frac{U}{X} = \omega C \, U$ mit $X = \frac{1}{\omega C}$.

$$|Q_C| = U \, I_C = U^2 \, \omega C$$

![bg right:40% 92%](img/kompensation.svg)

### Interaktiv: Kompensation

**Interaktiv:** [Wirk-, Blind- und Scheinleistung](https://davidstraub.de/teaching-apps/ac-power/)

Einstellung „Motor“, dann $C$ langsam erhöhen

1. Wie ändern sich der Netzstrom und der Strom im Verbraucher?
2. Was passiert mit dem Netzstrom, wenn $C$ zu groß wird? Warum?

### 📝 Aufgabe 22: Leistung und Kompensation

Ohne Taschenrechner, $\arctan \frac{4}{3} \approx 53°$.

Ein Verbraucher ($R = 30 \, \Omega$ und $\omega L = 40 \, \Omega$ in Reihe) liegt an $\underline{U} = 100 \, \text{V} \cdot e^{j0}$, $\omega = 1000 \, \text{s}^{-1}$.

a) Berechnen Sie den Strom $\underline{I}_V$ im Verbraucher in Polarform.

b) Berechnen Sie $\underline{S}$, $P$, $Q$ und $\cos\varphi$ des Verbrauchers.

c) Ein Kondensator soll die Blindleistung vollständig kompensieren. Berechnen Sie $C$.

d) Wie groß ist der Netzstrom vor und nach der Kompensation?

![bg right:36% 92%](img/kompensation.svg)

## 6. Wechselstrom

1. Sinusgrößen und Effektivwert
2. Zeiger und komplexe Rechnung
3. Impedanz der Grundelemente
4. Schaltungen mit Impedanzen
5. Zeigerdiagramm und Grenzfälle
6. Leistung
7. **Resonanz**

### Serienschwingkreis

$$\underline{Z} = R + j \left( \omega L - \frac{1}{\omega C} \right)$$

**Resonanz** (*resonance*): Die Blindwiderstände heben sich auf.

$$\omega_0 L = \frac{1}{\omega_0 C} \qquad\Rightarrow\qquad \omega_0 = \frac{1}{\sqrt{L C}}$$

Bei $\omega_0$:

- $\underline{Z} = R$ reell und minimal, Strom maximal
- Spule und Kondensator tauschen ihre Energie untereinander aus, die Quelle liefert nur Wirkleistung.

![bg right:36% 95%](img/resonanz-serie.svg)

### 🗳️ Spannung an der Spule

Serienschwingkreis bei Resonanz: $R = 10 \, \Omega$, $\omega_0 L = \frac{1}{\omega_0 C} = 100 \, \Omega$, $U = 1 \, \text{V}$

Wie groß ist die Spannung $U_L$ an der Spule?

A) $0 \, \text{V}$

B) kleiner als $1 \, \text{V}$

C) $1 \, \text{V}$

D) $10 \, \text{V}$

![bg right:38% 92%](img/rlc-reihe.svg)

### Spannungsüberhöhung

Bei Resonanz ist $\underline{Z} = R$:

$$I = \frac{U}{R} = \frac{1 \, \text{V}}{10 \, \Omega} = 0{,}1 \, \text{A}$$

$$U_L = \omega_0 L \cdot I = 10 \, \text{V}, \qquad U_C = \frac{1}{\omega_0 C} \cdot I = 10 \, \text{V}$$

- $\underline{U}_L$ und $\underline{U}_C$ sind gleich groß und entgegengesetzt, die Summe ist null.
- Am Widerstand liegt die ganze Quellenspannung.
- **Spannungsüberhöhung:** $U_L$ und $U_C$ können viel größer sein als $U$.

![bg right:34% 90%](img/resonanz-zeiger.svg)

### Parallelschwingkreis

$$\underline{Y} = \frac{1}{R} + j \left( \omega C - \frac{1}{\omega L} \right), \qquad \omega_0 = \frac{1}{\sqrt{L C}}$$

Bei $\omega_0$:

- $\underline{I}_L$ und $\underline{I}_C$ sind gleich groß und entgegengesetzt, die Summe ist null.
- $\underline{Y} = \frac{1}{R}$ minimal, also $\underline{Z} = R$ reell und **maximal**
- Die Quelle liefert nur den Strom durch $R$, der Strom $I$ ist minimal.
- Zwischen Spule und Kondensator pendelt die Energie über einen Kreisstrom.

![bg right:36% 95%](img/resonanz-parallel.svg)

### Resonanz erkennen

Die Schaltung nimmt **nur Wirkleistung** auf. Gleichwertig:

- $\text{Im}\,\underline{Z} = 0$
- $Q = 0$, $\cos\varphi = 1$
- $\underline{U}$ und $\underline{I}$ in Phase

| | $Z$ bei $\omega_0$ | $\omega < \omega_0$ | $\omega > \omega_0$ |
|---|---|---|---|
| Serienkreis | minimal | kapazitiv | induktiv |
| Parallelkreis | maximal | induktiv | kapazitiv |

### 📝 Klausuraufgabe: Zweipol

$\underline{U}_e = 8 \, \text{V} \cdot e^{j\pi/2}$ (komplexer Effektivwert), $R = 0{,}8 \, \text{k}\Omega$, $L = 16 \, \text{mH}$

Bei $\omega_g = 5 \cdot 10^4 \, \text{s}^{-1}$ nimmt die Schaltung $\underline{S} = 40 \, (1 + j) \, \text{mVA}$ auf.

a) Berechnen Sie $\underline{I}_e$. Welche Impedanzcharakteristik hat der Zweipol (Begründung)? *Ersatzwert:* $\underline{I}_e = 2{,}5 \, (1 + j) \, \text{mA}$

b) Berechnen Sie $\underline{Z}_e$ und $\underline{Y}_e$.

c) Berechnen Sie $\underline{I}_L$. *Ersatzwert:* $\underline{I}_L = 5 \, \text{mA}$

d) Berechnen Sie $\underline{I}_R$ und $\underline{U}_R$. *Ersatzwert:* $\underline{U}_R = 2 \, (-1 + j) \, \text{V}$

![bg right:36% 95%](img/klausur-zweipol.svg)

### 📝 Klausuraufgabe: Zweipol (Fortsetzung)

e) Berechnen Sie $\underline{U}_C$. Zeichnen Sie $\underline{I}_e$, $\underline{I}_L$, $\underline{U}_e$, $\underline{U}_R$ und $\underline{U}_C$ als Effektivwertzeiger (Achsen skalieren).

f) Geben Sie Effektivwert $I_e$, Amplitude $\hat{I}_e$ und Phase $\varphi_i$ von $\underline{I}_e$ an.

g) Geben Sie $\underline{Z}_e$ für $\omega \to 0$ und $\omega \to \infty$ an. Zeichnen Sie dazu die beiden Ersatzschaltungen.

h) Ein anderer Zweipol aus $R$, $L$ und $C$ nimmt bei einer bestimmten Kreisfrequenz $\omega_0$ nur Wirkleistung auf. Wie nennt man diesen Arbeitspunkt?

![bg right:36% 95%](img/klausur-zweipol.svg)

### 📝 Aufgabe 23: Resonanz

Ohne Taschenrechner. Serienschwingkreis mit $R = 5 \, \Omega$, $L = 20 \, \text{mH}$, $C = 50 \, \mu\text{F}$ an $U = 10 \, \text{V}$

a) Bei welcher Kreisfrequenz $\omega_0$ nimmt die Schaltung nur Wirkleistung auf?

b) Berechnen Sie $\underline{Z}$, $I$ und $U_L$ bei $\omega_0$.

c) Welche Impedanzcharakteristik hat die Schaltung bei $\frac{\omega_0}{2}$ (Begründung)?

d) Geben Sie $\underline{Z}$ für $\omega \to 0$ und $\omega \to \infty$ an.

![bg right:36% 92%](img/rlc-reihe.svg)

### Zusammenfassung: Wechselstrom

- **Effektivwert:** $\frac{\hat{A}}{\sqrt{2}}$ beim Sinus; komplexer Effektivwert $\underline{U} = U \, e^{j\varphi_u}$
- **Impedanz:** $R$, $j\omega L$, $\frac{1}{j\omega C}$; alle Gleichstrom-Methoden gelten komplex
- **Zeigerdiagramm:** gemeinsame Größe als Bezug, Zeiger aneinanderhängen
- **Grenzfälle:** Spule bei $\omega \to 0$ Kurzschluss, bei $\omega \to \infty$ offen; Kondensator umgekehrt
- **Leistung:** $P = U I \cos\varphi$ wird umgesetzt, $Q = U I \sin\varphi$ pendelt, $S = U I$; $\underline{S} = \underline{U} \, \underline{I}^* = P + jQ$
- **Kompensation:** Kondensator parallel zum induktiven Verbraucher, $|Q_C| = U^2 \, \omega C$
- **Resonanz:** $\text{Im}\,\underline{Z} = 0$, nur Wirkleistung; Serienkreis $Z$ minimal, Parallelkreis $Z$ maximal
