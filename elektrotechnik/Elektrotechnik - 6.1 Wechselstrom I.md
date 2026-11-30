---
marp: true
theme: hm
paginate: true
language: de
footer: Elektrotechnik – Straub
headingDivider: 3
---
# Elektrotechnik – 6. Wechselstrom I

**Luft- und Raumfahrttechnik Bachelor, 1. Semester**

David Straub

## 6. Wechselstrom

1. **Sinusgrößen und Effektivwert**
2. **Zeiger und komplexe Rechnung**
3. **Impedanz der Grundelemente**
4. Schaltungen mit Impedanzen
5. Zeigerdiagramm und Grenzfälle
6. Leistung
7. Resonanz

### Wechselgrößen

**Wechselgröße** (*alternating quantity*):

- periodisch mit der Periodendauer $T$: $u(t + T) = u(t)$
- Mittelwert null
- Grundform ist der Sinus. Jede periodische Größe lässt sich aus Sinusschwingungen zusammensetzen (Fourier).

$$u(t) = \hat{U} \sin(\omega t + \varphi_u)$$

- Amplitude $\hat{U}$
- Kreisfrequenz $\omega = 2\pi f = \frac{2\pi}{T}$, eine Periode entspricht $\omega T = 2\pi$
- Nullphasenwinkel $\varphi_u$: um so viel ist der Sinus nach links verschoben

![bg right:40% 92%](img/sinus-kenngroessen.svg)

### Phasenverschiebung

Gleiche Frequenz, verschiedene Nullphasenwinkel:

$$u(t) = \hat{U} \sin(\omega t + \varphi_u), \qquad i(t) = \hat{I} \sin(\omega t + \varphi_i)$$

**Phasenverschiebung** (*phase shift*): $\varphi = \varphi_u - \varphi_i$

- $\varphi > 0$: Die Spannung eilt dem Strom voraus.
- $\varphi < 0$: Der Strom eilt voraus.
- $\varphi = 0$: in Phase

Wer seinen Nulldurchgang nach oben **früher** hat, eilt voraus.

![bg right:40% 92%](img/phasenverschiebung.svg)

### Effektivwert: Definition

Welcher Gleichstrom $I$ heizt einen Widerstand genauso stark wie $i(t)$?

$$I^2 R \cdot T \stackrel{!}{=} \int_0^T i^2(t) \, R \, dt \quad\Rightarrow\quad \boxed{I = \sqrt{\frac{1}{T} \int_0^T i^2(t) \, dt}}$$

**Effektivwert** (*root mean square, RMS*): Wurzel aus dem Mittelwert des Quadrats

Multimeter zeigen den Effektivwert an.

### Effektivwert des Sinus

$i^2(t)$ schwankt symmetrisch um $\frac{1}{2} \hat{I}^2$. Der Mittelwert ist also $\frac{1}{2} \hat{I}^2$:

$$I = \sqrt{\tfrac{1}{2} \hat{I}^2} = \frac{\hat{I}}{\sqrt{2}} \approx 0{,}71 \cdot \hat{I}$$

Netzspannung: $U = 230 \, \text{V}$, also $\hat{U} = \sqrt{2} \cdot 230 \, \text{V} \approx 325 \, \text{V}$

**Ab jetzt:** $U$, $I$ ohne Dach sind Effektivwerte.

![bg right:40% 90%](img/effektivwert.svg)

### 🗳️ Effektivwert einer Rechteckspannung

Eine Rechteckspannung springt je eine halbe Periode lang zwischen $+10 \, \text{V}$ und $-10 \, \text{V}$.

Wie groß ist ihr Effektivwert?

A) $0 \, \text{V}$

B) $6{,}4 \, \text{V}$

C) $7{,}1 \, \text{V}$

D) $10 \, \text{V}$

![bg right:40% 92%](img/rechteck-pm10.svg)

### 📝 Aufgabe 17: Effektivwert

Ohne Taschenrechner ($\sqrt{2} \approx 1{,}4$).

a) Ein Oszilloskop zeigt eine sinusförmige Spannung mit $\hat{U} = 17 \, \text{V}$. Was zeigt ein Multimeter an?

b) Eine Pulsspannung springt je eine halbe Periode lang zwischen $10 \, \text{V}$ und $0 \, \text{V}$. Berechnen Sie den Mittelwert $\overline{u} = \frac{1}{T} \int_0^T u \, dt$ und den Effektivwert $U$.

c) Ein Heizwiderstand liegt einmal an dieser Pulsspannung, einmal an $5 \, \text{V}$ Gleichspannung. Wo heizt er stärker, und um welchen Faktor?

![bg right:36% 92%](img/puls-0-10.svg)

### Zeiger

Ein Sinus lässt sich als rotierender Pfeil darstellen, als **Zeiger** (*phasor*):

- Länge: Amplitude $\hat{U}$
- Winkel bei $t = 0$: Nullphasenwinkel $\varphi_u$
- dreht mit $\omega$ gegen den Uhrzeigersinn
- Die Höhe der Spitze ist $u(t) = \hat{U} \sin(\omega t + \varphi_u)$.

Alle Größen einer Schaltung drehen mit **demselben** $\omega$. Es genügt, die Zeiger bei $t = 0$ zu zeichnen. Der Winkel zwischen zwei Zeigern ist ihre Phasenverschiebung.

![bg right:48% 95%](img/zeiger-rotation.svg)

### 🗳️ Zwei Spannungen in Reihe

Zwei Wechselspannungen gleicher Frequenz liegen in Reihe: $\hat{U}_1 = 3 \, \text{V}$ und $\hat{U}_2 = 4 \, \text{V}$, $u_2$ eilt $u_1$ um $90°$ voraus.

Welche Amplitude hat die Summe $u = u_1 + u_2$?

A) $1 \, \text{V}$

B) $5 \, \text{V}$

C) $7 \, \text{V}$

D) keine feste Amplitude, die Summe ist kein Sinus mehr

![bg right:40% 92%](img/pi-zwei-spannungen.svg)

### Sinusgrößen addieren heißt Zeiger addieren

- Ihr Zeiger ist die Vektorsumme der einzelnen Zeiger.
- Beide Zeiger drehen gemeinsam, also dreht auch die Summe starr mit. Die Summe ist wieder ein Sinus derselben Frequenz.
- Hier: $\hat{U} = \sqrt{3^2 + 4^2} \, \text{V} = 5 \, \text{V}$. Die Maxima von $u_1$ und $u_2$ liegen zu verschiedenen Zeiten.

Pfeile in einer Ebene addieren und drehen: Dafür gibt es die **komplexen Zahlen**.

![bg right:38% 92%](img/zeiger-addition.svg)

### 🗳️ Komplexe Zahlen: Aufwärmen

In der Elektrotechnik heißt die imaginäre Einheit $j$, weil $i$ schon der Strom ist: $j^2 = -1$.

Was ist $\dfrac{1}{j}$?

A) $j$

B) $-j$

C) $1$

D) $-1$

### Komplexe Zahlen: Darstellung

**Komponentenform:** $\underline{z} = a + jb$ mit Realteil $a$ und Imaginärteil $b$

**Polarform:** $\underline{z} = z \, e^{j\varphi}$ mit Betrag $z$ und Winkel $\varphi$

**Euler:** $e^{j\varphi} = \cos\varphi + j \sin\varphi$

**Umrechnung:**

- $a = z \cos\varphi$, $b = z \sin\varphi$
- $z = \sqrt{a^2 + b^2}$, $\varphi = \arctan\frac{b}{a}$, bei $a < 0$ zusätzlich $+180°$
  Beispiel: $-1 + j$ liegt links oben, $\varphi = -45° + 180° = 135°$

Unterstrichen: komplexe Größe. Ohne Unterstrich: ihr Betrag.

![bg right:36% 92%](img/komplexe-ebene-umrechnung.svg)

### Komplexe Zahlen: Rechnen

- **Addieren:** in Komponentenform, Real- und Imaginärteile getrennt
- **Multiplizieren:** in Polarform, Beträge multiplizieren, Winkel addieren
- **Dividieren:** in Polarform, Beträge dividieren, Winkel subtrahieren; in Komponentenform mit dem konjugierten Nenner erweitern
- **Konjugiert:** $\underline{z}^* = a - jb = z \, e^{-j\varphi}$, und $\underline{z} \, \underline{z}^* = z^2$

**Merken:** $j = e^{j90°}$. Mal $j$ dreht um $+90°$, durch $j$ dreht um $-90°$.

![bg right:36% 92%](img/euler.svg)

## 6. Wechselstrom

1. Sinusgrößen und Effektivwert
2. **Zeiger und komplexe Rechnung**
3. **Impedanz der Grundelemente**
4. Schaltungen mit Impedanzen
5. Zeigerdiagramm und Grenzfälle
6. Leistung
7. Resonanz

### Komplexer Effektivwert

Der rotierende Zeiger ist eine komplexe Zahl, $u(t)$ ist ihr Imaginärteil (die Höhe):

$$\hat{U} \, e^{j(\omega t + \varphi_u)} = \hat{U} \, e^{j\varphi_u} \cdot \underbrace{e^{j\omega t}}_{\text{Drehung}}$$

Die Drehung ist für alle Größen gleich und wird weggelassen. Ab jetzt **Effektivwertzeiger**, Länge = Effektivwert:

$$u(t) = \sqrt{2} \, U \sin(\omega t + \varphi_u) \quad\longleftrightarrow\quad \underline{U} = U \, e^{j\varphi_u}$$

**Beispiel:** $\underline{U} = 8 \, \text{V} \cdot e^{j90°} = 8 \, \text{V} \cdot e^{j\pi/2}$

- Effektivwert $U = 8 \, \text{V}$, Amplitude $\hat{U} = \sqrt{2} \cdot 8 \, \text{V} \approx 11{,}3 \, \text{V}$
- Nullphasenwinkel $\varphi_u = 90°$

![bg right:34% 92%](img/komplexer-effektivwert.svg)

### 📝 Aufgabe 18: Zeiger und komplexe Zahlen

Ohne Taschenrechner. Hinweis: $\cos x = \sin(x + 90°)$

a) Geben Sie die komplexen Effektivwerte an:
$u(t) = \sqrt{2} \cdot 230 \, \text{V} \cdot \sin(\omega t)$, $\quad i(t) = -\sqrt{2} \cdot 5 \, \text{A} \cdot \cos(\omega t)$

b) Zeichnen Sie beide Zeiger. Welche Größe eilt vor, um wie viel?

c) Berechnen Sie $\underline{U} / \underline{I}$ in Polar- und Komponentenform.

d) Gegeben $\underline{z}_1 = 3 + 4j$ und $\underline{z}_2 = 4 - 3j$. Berechnen Sie $\underline{z}_1 + \underline{z}_2$, $\underline{z}_1 \cdot \underline{z}_2$ und $\underline{z}_1 / \underline{z}_2$.

### Ableiten im Zeigerbild

Der Zeitverlauf ist die Höhe des rotierenden Zeigers $\sqrt{2} \, \underline{U} \, e^{j\omega t}$. Ableiten nach der Zeit:

$$\frac{d}{dt} \left( \underline{U} \, e^{j\omega t} \right) = j\omega \cdot \underline{U} \, e^{j\omega t}$$

**Ableiten heißt: Zeiger mal $j\omega$**

- $\omega$-mal so lang
- um $90°$ voraus

Probe: $\frac{d}{dt} \sin \omega t = \omega \cos \omega t = \omega \sin(\omega t + 90°)$

Aus Differentialgleichungen werden algebraische Gleichungen.

![bg right:38% 92%](img/ableitung-jomega.svg)

### Impedanz

Wie beim Gleichstrom: Spannung durch Strom, jetzt mit komplexen Effektivwerten.

**Impedanz** (*impedance*), der komplexe Widerstand:

$$\underline{Z} = \frac{\underline{U}}{\underline{I}} = \frac{U}{I} \, e^{j(\varphi_u - \varphi_i)}$$

- Betrag $Z = \frac{U}{I}$ (Effektivwerte)
- Winkel = Phasenverschiebung $\varphi$

**Admittanz** (*admittance*), der komplexe Leitwert: $\underline{Y} = \dfrac{1}{\underline{Z}}$

### 🗳️ Spule bei doppelter Frequenz

Eine ideale Spule liegt an einer sinusförmigen Spannung mit $U = 10 \, \text{V}$. Die Frequenz wird verdoppelt, $U$ bleibt gleich.

Was passiert mit dem Strom $I$?

A) Er verdoppelt sich.

B) Er bleibt gleich.

C) Er halbiert sich.

D) Er sinkt auf ein Viertel.

![bg right:30% 85%](img/pi-spule-frequenz.svg)

### Spule: Impedanz $j\omega L$

Aus 5.2: $u = L \, \dfrac{di}{dt}$. Im Zeigerbild:

$$\underline{U} = j\omega L \cdot \underline{I}$$

- Betrag: $U = \omega L \cdot I$. Die Impedanz wächst mit der Frequenz.
- Winkel: $+90°$. **An der Spule eilt die Spannung dem Strom um $90°$ voraus.**

Anschaulich: $u$ ist am größten, wo sich $i$ am schnellsten ändert, im Nulldurchgang von $i$.

![bg right:45% 95%](img/zeiger-spule.svg)

### Kondensator: Impedanz $\frac{1}{j\omega C}$

Aus $Q = C \, u$ und $i = \frac{dQ}{dt}$ folgt $i = C \, \dfrac{du}{dt}$. Im Zeigerbild:

$$\underline{I} = j\omega C \cdot \underline{U} \quad\Rightarrow\quad \underline{U} = \frac{1}{j\omega C} \cdot \underline{I} = -j \, \frac{1}{\omega C} \cdot \underline{I}$$

- Betrag: $U = \frac{1}{\omega C} \cdot I$. Die Impedanz sinkt mit der Frequenz.
- Winkel: $-90°$. **Am Kondensator eilt der Strom der Spannung um $90°$ voraus.**

![bg right:45% 95%](img/zeiger-kondensator.svg)

### Übersicht: Impedanzen der Grundelemente

| | Widerstand | Spule | Kondensator |
|---|---|---|---|
| $\underline{Z}$ | $R$ | $j\omega L$ | $\frac{1}{j\omega C} = -j \frac{1}{\omega C}$ |
| $\varphi$ | $0$ | $+90°$ | $-90°$ |
| $\underline{Y}$ | $\frac{1}{R}$ | $\frac{1}{j\omega L}$ | $j\omega C$ |

Allgemein: $\underline{Z} = R + jX$

- $R$: **Wirkwiderstand** (*resistance*)
- $X$: **Blindwiderstand** (*reactance*), $X_L = \omega L$, $X_C = -\frac{1}{\omega C}$

### 📝 Aufgabe 19: Impedanzen

Ohne Taschenrechner. $\omega = 1000 \, \text{s}^{-1}$, $L = 20 \, \text{mH}$, $C = 12{,}5 \, \mu\text{F}$

a) Berechnen Sie $\underline{Z}_L$ und $\underline{Z}_C$.

b) Die Spule liegt allein an $\underline{U} = 10 \, \text{V} \cdot e^{j0}$. Berechnen Sie $\underline{I}_L$ und zeichnen Sie $\underline{U}$ und $\underline{I}_L$.

c) Dasselbe für den Kondensator allein.

d) Bei welcher Kreisfrequenz sind die Beträge von $\underline{Z}_L$ und $\underline{Z}_C$ gleich?

### Zusammenfassung

- **Effektivwert:** $I = \sqrt{\frac{1}{T} \int_0^T i^2 \, dt}$, beim Sinus $\frac{\hat{I}}{\sqrt{2}}$
- **Zeiger:** Sinusgrößen gleicher Frequenz addieren sich wie Pfeile.
- **Komplexer Effektivwert:** $\underline{U} = U \, e^{j\varphi_u}$
- **Ableiten** heißt: Zeiger mal $j\omega$.
- **Impedanz:** $\underline{Z} = \frac{\underline{U}}{\underline{I}}$; $\underline{Z}_R = R$, $\underline{Z}_L = j\omega L$, $\underline{Z}_C = \frac{1}{j\omega C}$
- Spule: Spannung eilt vor. Kondensator: Strom eilt vor.
