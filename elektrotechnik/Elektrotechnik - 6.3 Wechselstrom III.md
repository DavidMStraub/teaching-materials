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

### Leistung an R, L und C

Momentanleistung $p(t) = u(t) \cdot i(t)$

**Widerstand:** $u$ und $i$ in Phase, $p \geq 0$

$$P = \overline{p} = U I$$

**Spule und Kondensator:** $90°$ verschoben, $p$ wechselt das Vorzeichen

- Viertelperiode lang nimmt die Spule Energie auf (Feld baut sich auf), dann gibt sie sie zurück.
- Im Mittel: $P = 0$. Die Energie **pendelt** zwischen Quelle und Feld.

![bg right:42% 95%](img/leistung-r-l.svg)

### Beliebige Phasenverschiebung

Mit $u = \sqrt{2} \, U \sin(\omega t + \varphi)$ und $i = \sqrt{2} \, I \sin(\omega t)$:

$$p(t) = \underbrace{U I \cos\varphi \, \big(1 - \cos 2\omega t\big)}_{\text{Mittelwert } U I \cos\varphi} + \underbrace{U I \sin\varphi \, \sin 2\omega t}_{\text{Mittelwert } 0}$$

- $p$ schwingt mit **doppelter** Frequenz.
- Ein Anteil wird umgesetzt, ein Anteil pendelt.
- Zeitweise ist $p < 0$: Energie fließt zur Quelle zurück.

![bg right:36% 92%](img/momentanleistung.svg)

### Wirk-, Blind- und Scheinleistung

**Wirkleistung** (*active power*), Mittelwert von $p$:
$$P = U I \cos\varphi \qquad [P] = \text{W}$$

**Blindleistung** (*reactive power*), Amplitude des pendelnden Anteils:
$$Q = U I \sin\varphi \qquad [Q] = \text{var}$$

**Scheinleistung** (*apparent power*), bestimmt Strom und Leitungsquerschnitt:
$$S = U I = \sqrt{P^2 + Q^2} \qquad [S] = \text{VA}$$

**Leistungsfaktor:** $\cos\varphi = \frac{P}{S}$

![bg right:34% 92%](img/leistungsdreieck.svg)

### Komplexe Scheinleistung

$$\underline{S} = \underline{U} \cdot \underline{I}^* = U I \, e^{j(\varphi_u - \varphi_i)} = P + jQ$$

Der konjugierte Strom sorgt dafür, dass sich die Winkel **subtrahieren**.

- $\text{Re}\,\underline{S} = P$, $\text{Im}\,\underline{S} = Q$
- $Q > 0$: induktiv, $Q < 0$: kapazitiv (wie $\text{Im}\,\underline{Z}$)
- Mit $\underline{U} = \underline{Z} \, \underline{I}$: $\underline{S} = \underline{Z} \, I^2$

**Rückwärts:** Aus $\underline{S}$ und $\underline{U}$ folgt der Strom: $\underline{I} = \left( \frac{\underline{S}}{\underline{U}} \right)^*$

![bg right:34% 92%](img/leistungsdreieck.svg)

### 🗳️ Scheinleistung berechnen

An einem Zweipol liegt $\underline{U} = 10 \, \text{V} \cdot e^{j0}$, es fließt $\underline{I} = (1 - j) \, \text{A}$.

Wie groß ist $\underline{S}$?

A) $(10 + j10) \, \text{VA}$

B) $(10 - j10) \, \text{VA}$

C) $10 \, \text{VA}$

D) $14{,}1 \, \text{VA}$

### 🗳️ Strom im Verbraucher

Parallel zu einem Motor wird ein passender Kondensator geschaltet. Er gleicht die Blindleistung des Motors vollständig aus.

Was passiert mit dem Strom **durch den Motor**?

A) Er steigt.

B) Er bleibt gleich.

C) Er sinkt auf $\frac{P}{U}$.

D) Er wird null.

![bg right:40% 92%](img/kompensation.svg)

### Blindleistungskompensation

Blindleistung pendelt, erhöht aber den Strom im Netz: $I = \frac{S}{U}$

**Kompensation** (*power factor correction*): Kondensator **parallel** zum induktiven Verbraucher

- Am Verbraucher ändert sich nichts: gleiche Spannung, gleicher Strom, gleiches $P$.
- Der Kondensator liefert $Q_C = -Q$. Die Blindleistung pendelt jetzt zwischen Spule und Kondensator.
- Netz: $S = P$, der Netzstrom sinkt auf $\frac{P}{U}$.

Bemessung: $|Q_C| = U^2 \, \omega C$

![bg right:40% 92%](img/kompensation.svg)

### 📝 Aufgabe 22: Leistung und Kompensation

Ohne Taschenrechner, $\arctan \frac{4}{3} \approx 53°$.

Ein Verbraucher ($R = 30 \, \Omega$ und $\omega L = 40 \, \Omega$ in Reihe) liegt an $\underline{U} = 100 \, \text{V} \cdot e^{j0}$, $\omega = 1000 \, \text{s}^{-1}$.

a) Berechnen Sie $\underline{I}$ in Polarform.

b) Berechnen Sie $\underline{S}$, $P$, $Q$ und $\cos\varphi$.

c) Ein Kondensator soll die Blindleistung vollständig kompensieren. Wie muss er geschaltet werden (Begründung)?

d) Berechnen Sie $C$.

e) Wie groß ist der Netzstrom vor und nach der Kompensation?

![bg right:36% 92%](img/kompensation.svg)

## 6. Wechselstrom

1. Sinusgrößen und Effektivwert
2. Zeiger und komplexe Rechnung
3. Impedanz der Grundelemente
4. Schaltungen mit Impedanzen
5. Zeigerdiagramm und Grenzfälle
6. **Leistung**
7. **Resonanz**

### Serienschwingkreis

$$\underline{Z} = R + j \left( \omega L - \frac{1}{\omega C} \right)$$

**Resonanz** (*resonance*): Die Blindwiderstände heben sich auf.

$$\omega_0 L = \frac{1}{\omega_0 C} \qquad\Rightarrow\qquad \omega_0 = \frac{1}{\sqrt{L C}}$$

Bei $\omega_0$: $\underline{Z} = R$ reell und minimal, Strom maximal

- $\omega < \omega_0$: kapazitiv
- $\omega > \omega_0$: induktiv

![bg right:38% 92%](img/resonanz-serie.svg)

### 🗳️ Spannung an der Spule

Serienschwingkreis bei Resonanz: $R = 10 \, \Omega$, $\omega_0 L = \frac{1}{\omega_0 C} = 100 \, \Omega$, $U = 1 \, \text{V}$

Wie groß ist die Spannung $U_L$ an der Spule?

A) $0 \, \text{V}$

B) kleiner als $1 \, \text{V}$

C) $1 \, \text{V}$

D) $10 \, \text{V}$

![bg right:38% 92%](img/rlc-reihe.svg)

### Parallelschwingkreis

$$\underline{Y} = \frac{1}{R} + j \left( \omega C - \frac{1}{\omega L} \right), \qquad \omega_0 = \frac{1}{\sqrt{L C}}$$

Bei $\omega_0$: $\underline{Y}$ minimal, also $\underline{Z} = R$ reell und **maximal**, Strom von außen minimal

- Zwischen L und C fließt ein großer Kreisstrom, die Energie pendelt zwischen beiden.
- Serienkreis: $Z$ minimal. Parallelkreis: $Z$ maximal.

![bg right:38% 92%](img/resonanz-parallel.svg)

### Resonanz erkennen

Die Schaltung nimmt **nur Wirkleistung** auf. Gleichwertig:

- $\text{Im}\,\underline{Z} = 0$
- $Q = 0$, $\cos\varphi = 1$
- $\underline{U}$ und $\underline{I}$ in Phase

**Vorgehen in gemischten Schaltungen:** $\underline{Z}_\text{ges}(\omega)$ aufstellen, $\text{Im}\,\underline{Z}_\text{ges}(\omega_0) = 0$ lösen

$\omega_0 = \frac{1}{\sqrt{LC}}$ gilt nur für den reinen Serien- und Parallelkreis.

### 📝 Klausuraufgabe: Zweipol

$\underline{U} = U \, e^{j\varphi_u} = 8 \, \text{V} \cdot e^{j\pi/2}$ (komplexer Effektivwert), $R = 0{,}8 \, \text{k}\Omega$, $L = 16 \, \text{mH}$

Bei $\omega_g = 5 \cdot 10^4 \, \text{s}^{-1}$ nimmt die Schaltung $\underline{S} = 40 \, (1 + j) \, \text{mVA}$ auf.

a) Berechnen Sie $\underline{I}_e$. Welche Impedanzcharakteristik hat der Zweipol (Begründung)? *Ersatzwert:* $\underline{I}_e = 2{,}5 \, (1 + j) \, \text{mA}$

b) Berechnen Sie $\underline{Z}_e$ und $\underline{Y}_e$.

c) Berechnen Sie $\underline{I}_L$. *Ersatzwert:* $\underline{I}_L = 5 \, \text{mA}$

d) Berechnen Sie $\underline{I}_R$ und $\underline{U}_R$. *Ersatzwert:* $\underline{U}_R = 2 \, (-1 + j) \, \text{V}$

![bg right:36% 95%](img/klausur-zweipol.svg)

### 📝 Klausuraufgabe: Zweipol (Fortsetzung)

e) Berechnen Sie $\underline{U}_C$. Zeichnen Sie $\underline{I}_e$, $\underline{I}_L$, $\underline{U}_e$, $\underline{U}_R$ und $\underline{U}_C$ als Effektivwertzeiger (Achsen skalieren).

f) Geben Sie Effektivwert $I_e$, Amplitude $\hat{I}_e$ und Phase $\varphi_i$ von $\underline{I}_e$ an.

Bei einer bestimmten Kreisfrequenz $\omega_0$ nimmt der Zweipol nur Wirkleistung auf.

g) Wie nennt man diesen Arbeitspunkt?

h) Geben Sie $\underline{Z}_e$ für $\omega \to 0$ und $\omega \to \infty$ an. Erläutern Sie damit die Wirkung des Zweipols.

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
- **Leistung:** $\underline{S} = \underline{U} \, \underline{I}^* = P + jQ$; Kompensation mit Kondensator parallel
- **Resonanz:** $\text{Im}\,\underline{Z} = 0$, nur Wirkleistung; Serienkreis $Z$ minimal, Parallelkreis $Z$ maximal
