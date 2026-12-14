# Formelsammlung Elektrotechnik

## Konstanten

| Größe | Wert |
|---|---|
| Elementarladung | $e = 1{,}602 \cdot 10^{-19} \, \text{C}$ |
| Elektrische Feldkonstante | $\varepsilon_0 \approx 8{,}854 \cdot 10^{-12} \, \frac{\text{As}}{\text{Vm}}$ |
| Magnetische Feldkonstante | $\mu_0 \approx 4\pi \cdot 10^{-7} \, \frac{\text{Vs}}{\text{Am}} \approx 1{,}257 \cdot 10^{-6} \, \frac{\text{Vs}}{\text{Am}}$ |

## 1. Einheiten

Größe = Zahlenwert · Einheit: $x = \lbrace x \rbrace \cdot [x]$

**SI-Basiseinheiten:** s, m, kg, A, K, mol, cd

| Präfix | Faktor | Präfix | Faktor |
|---|---|---|---|
| p (Piko) | $10^{-12}$ | k (Kilo) | $10^{3}$ |
| n (Nano) | $10^{-9}$ | M (Mega) | $10^{6}$ |
| µ (Mikro) | $10^{-6}$ | G (Giga) | $10^{9}$ |
| m (Milli) | $10^{-3}$ | T (Tera) | $10^{12}$ |

| Größe | Einheit | Basiseinheiten |
|---|---|---|
| Kraft $F$ | $\text{N}$ | $\frac{\text{kg} \cdot \text{m}}{\text{s}^2}$ |
| Energie $W$ | $\text{J} = \text{N} \cdot \text{m} = \text{V} \cdot \text{A} \cdot \text{s}$ | $\frac{\text{kg} \cdot \text{m}^2}{\text{s}^2}$ |
| Leistung $P$ | $\text{W} = \text{J}/\text{s} = \text{V} \cdot \text{A}$ | $\frac{\text{kg} \cdot \text{m}^2}{\text{s}^3}$ |
| Ladung $Q$ | $\text{C}$ | $\text{A} \cdot \text{s}$ |
| Spannung $U$ | $\text{V} = \text{J}/\text{C} = \text{W}/\text{A}$ | $\frac{\text{kg} \cdot \text{m}^2}{\text{A} \cdot \text{s}^3}$ |
| Elektrische Feldstärke $E$ | $\text{V}/\text{m} = \text{N}/\text{C}$ | $\frac{\text{kg} \cdot \text{m}}{\text{A} \cdot \text{s}^3}$ |
| Widerstand $R$ | $\Omega = \text{V}/\text{A}$ | $\frac{\text{kg} \cdot \text{m}^2}{\text{A}^2 \cdot \text{s}^3}$ |
| Spezifischer Widerstand $\rho$ | $\Omega \cdot \text{m}$ | $\frac{\text{kg} \cdot \text{m}^3}{\text{A}^2 \cdot \text{s}^3}$ |
| Leitwert $G$ | $\text{S} = 1/\Omega$ | $\frac{\text{A}^2 \cdot \text{s}^3}{\text{kg} \cdot \text{m}^2}$ |
| Kapazität $C$ | $\text{F} = \text{C}/\text{V}$ | $\frac{\text{A}^2 \cdot \text{s}^4}{\text{kg} \cdot \text{m}^2}$ |
| Magn. Fluss $\Phi$ | $\text{Wb} = \text{V} \cdot \text{s}$ | $\frac{\text{kg} \cdot \text{m}^2}{\text{A} \cdot \text{s}^2}$ |
| Magn. Flussdichte $B$ | $\text{T} = \text{Vs}/\text{m}^2$ | $\frac{\text{kg}}{\text{A} \cdot \text{s}^2}$ |
| Induktivität $L$ | $\text{H} = \text{Vs}/\text{A}$ | $\frac{\text{kg} \cdot \text{m}^2}{\text{A}^2 \cdot \text{s}^2}$ |

## 2. Das elektrische Feld

::: grund
**Coulomb’sches Gesetz** (Punktladungen im Abstand $r$):
$$|\vec{F}_{12}| = \frac{1}{4\pi\varepsilon_0} \cdot \frac{|Q_1 Q_2|}{r^2}$$
gleichnamig: Abstoßung, ungleichnamig: Anziehung
:::

::: grund
**Feldstärke:** $\vec{E} = \dfrac{\vec{F}}{Q} \;\Leftrightarrow\; \vec{F} = Q \vec{E}$

**Superposition:** $\vec{E} = \sum_i \vec{E}_i$
:::

**Punktladung:** $\vec{E}(\vec{r}) = \dfrac{Q}{4\pi\varepsilon_0 r^2} \, \vec{e}_r$ [← Coulomb, $\vec{E} = \vec{F}/Q$]{.her}

::: grund
**Flussdichte:** $\vec{D} = \varepsilon_0 \varepsilon_r \vec{E} = \varepsilon \vec{E}$
:::

**Dielektrikum:** $E_\text{Materie} = E_\text{Vakuum}/\varepsilon_r$, $D$ bleibt gleich ($\varepsilon_r \geq 1$) [← Gauß mit freien Ladungen, $D = \varepsilon_0\varepsilon_r E$]{.her}

::: grund
**Elektrischer Fluss:** $\Psi = \int_A \vec{D} \cdot d\vec{A}$, homogen: $\Psi = D A \cos\alpha$

**Satz von Gauß:** $\oint_A \vec{D} \cdot d\vec{A} = Q_\text{innen}$ (freie Ladungen)
:::

**Bei Symmetrie:** $D \cdot A_\text{Hülle} = Q_\text{innen}$, z.B. Kugel: $D \cdot 4\pi r^2 = Q$ [← Gauß, $D$ senkrecht und konstant auf der Hülle]{.her}

::: grund
**Spannung und Arbeit** (wegunabhängig):
$$U_{12} = \varphi_1 - \varphi_2 = \int_{P_1}^{P_2} \vec{E} \cdot d\vec{s}$$
$$W_{12} = Q \cdot U_{12}$$
:::

**Potential** einer Punktladung: $\varphi(r) = \dfrac{Q}{4\pi\varepsilon_0\varepsilon_r \, r}$ [← $U_{12} = \int \vec{E} \cdot d\vec{s}$ mit $E$ der Punktladung]{.her}

**Homogenes Feld:** $U = E \cdot d$ [← $U_{12} = \int \vec{E} \cdot d\vec{s}$ mit konstantem $E$]{.her}

::: grund
**Kapazität:** $C = \dfrac{Q}{U}$
:::

**Plattenkondensator:** $D = \dfrac{Q}{A}$ [← Gauß, Superposition beider Platten]{.her}

$$C = \frac{\varepsilon_0 \varepsilon_r A}{d}$$

[← $D = Q/A$, $D = \varepsilon_0\varepsilon_r E$, $U = E d$, $C = Q/U$]{.her}

| | Parallel (gleiches $U$) | Reihe (gleiches $Q$) |
|---|---|---|
| Kondensatoren | $C_\text{ges} = \sum C_i$ | $\frac{1}{C_\text{ges}} = \sum \frac{1}{C_i}$ |

[← $C = Q/U$; parallel: Ladungen addieren sich, Reihe: Spannungen addieren sich]{.her}

**Energie:** $W = \frac{1}{2} C U^2 = \frac{1}{2} Q U = \dfrac{Q^2}{2C}$ [← $W = Q U$ beim Laden, Spannung steigt von 0 auf $U$, im Mittel $U/2$]{.her}

## 3. Gleichstrom

::: grund
**Stromstärke:** $I = \dfrac{dQ}{dt}$, konstant: $I = \dfrac{\Delta Q}{\Delta t}$

**Stromdichte:** $J = \dfrac{I}{A}$
:::

Ungleichmäßig verteilt: $I = \int_A \vec{J} \cdot d\vec{A}$ [← $J = I/A$ auf Flächenstücke $dA$]{.her}

Driftgeschwindigkeit: $\vec{J} = \rho_\mathrm{e} \vec{v}_d$, $\quad \rho_\mathrm{e} = -n e$ [← Ladung pro Volumen mal Geschwindigkeit]{.her}

::: grund
**Ohm’sches Gesetz:** $\vec{J} = \sigma \vec{E}$, $\quad U = R \cdot I$

**Leitwert:** $G = \dfrac{1}{R}$, $\quad$ **spezifischer Widerstand:** $\rho = \dfrac{1}{\sigma}$
:::

**Widerstand eines Leiters:** $R = \rho \dfrac{l}{A}$, $\quad G = \sigma \dfrac{A}{l}$ [← $J = \sigma E$, $J = I/A$, $U = E l$]{.her}

::: grund
**Temperatur:** $R(T) = R(T_0) \cdot [1 + \alpha (T - T_0)]$
:::

::: grund
**Zählpfeile:** Verbraucher: $U$, $I$ gleichsinnig. Erzeuger: gegensinnig.

**Knotenregel:** $\sum I_\text{zu} = \sum I_\text{ab}$

**Maschenregel:** $\sum U = 0$ im Umlauf, Pfeil in Umlaufrichtung $+U$, dagegen $-U$

$k$ Knoten, $z$ Zweige: $k-1$ Knoten- und $z-(k-1)$ Maschengleichungen
:::

| | Reihe (gleiches $I$) | Parallel (gleiches $U$) |
|---|---|---|
| Gesamt | $R_\text{ges} = \sum R_i$ | $G_\text{ges} = \sum G_i$ |
| zwei | $R_1 + R_2$ | $R_1 \parallel R_2 = \frac{R_1 R_2}{R_1 + R_2}$ |
| Teiler | $U_2 = U \frac{R_2}{R_1 + R_2}$ | $I_1 = I \frac{R_2}{R_1 + R_2}$ |

[← Reihe: Maschenregel und $U = RI$; parallel: Knotenregel und $I = U/R$]{.her}

::: grund
**Reale Quelle:** ideale Spannungsquelle $U_0$ in Reihe mit $R_i$ oder ideale Stromquelle $I_0$ parallel zu $R_i$

Ideale Spannungsquelle: $R_i = 0$. Ideale Stromquelle: $R_i \to \infty$
:::

**Spannungsquelle:** $U = U_0 - R_i I$ [← Maschenregel im Modell]{.her}

**Stromquelle:** $I = I_0 - \dfrac{U}{R_i}$ [← Knotenregel im Modell]{.her}

Leerlauf: $U = U_0$. Kurzschluss: $I_k = \dfrac{U_0}{R_i} = I_0$ [← $I = 0$ bzw. $U = 0$ einsetzen]{.her}

**Umrechnung** (gleiches $R_i$): $U_0 = I_0 R_i \;\Leftrightarrow\; I_0 = \dfrac{U_0}{R_i}$ [← gleiche Leerlaufspannung, gleicher Kurzschlussstrom]{.her}

::: grund
**Ersatzquelle an Klemmen a–b:**

1. $U_0$ = Leerlaufspannung an den offenen Klemmen
2. $R_i$: Spannungsquellen → Kurzschluss, Stromquellen → Unterbrechung, Widerstand zwischen a und b
3. oder: Kurzschlussstrom $I_k$, dann $R_i = U_0/I_k$
:::

**Aktive Zweipole in Reihe:** $U_{0,\text{ges}} = \sum U_{0,j}$, $\quad R_{i,\text{ges}} = \sum R_{i,j}$ [← Maschenregel]{.her}

**Aktive Zweipole parallel:**
$$I_{k,\text{ges}} = \sum_j \frac{U_{0,j}}{R_{i,j}}, \qquad \frac{1}{R_{i,\text{ges}}} = \sum_j \frac{1}{R_{i,j}}$$
$$U_{0,\text{ges}} = I_{k,\text{ges}} R_{i,\text{ges}}$$

[← in Stromquellen umrechnen, Knotenregel]{.her}

Ausgleichsstrom zweier Quellen im Leerlauf: $I_\text{A} = \dfrac{U_{0,1} - U_{0,2}}{R_{i,1} + R_{i,2}}$ [← Maschenregel]{.her}

::: grund
**Leistung:** $P = \dfrac{dW}{dt} = U I$

**Wirkungsgrad:** $\eta = \dfrac{P}{P_0}$, $P_0$: Leistung der idealen Quelle
:::

$P = I^2 R = \dfrac{U^2}{R}$ [← $P = UI$, $U = RI$]{.her}

Konstante Leistung: $W = U I t$ [← $P = dW/dt$]{.her}

**Leistungsanpassung** (Last $R$ an Quelle $U_0$, $R_i$):
$$P = U_0^2 \frac{R}{(R_i + R)^2}, \qquad P_\text{max} = \frac{U_0^2}{4 R_i} \text{ bei } R = R_i$$

[← $P = I^2 R$ mit $I = U_0/(R_i + R)$; Maximum: $dP/dR = 0$]{.her}

$\eta = \dfrac{R}{R_i + R}$, bei Anpassung $\eta = 0{,}5$ [← $\eta = P/P_0$, $P = I^2 R$, $P_0 = U_0 I$]{.her}

**Arbeitspunkt:** Schnitt von $U = U_0 - R_i I$ (Quelle) und $U = R I$ (Last) [← Quelle und Last führen dasselbe $U$ und $I$]{.her}

**Messen:** Voltmeter parallel ($R_V \to \infty$ ideal), Strom über Shunt: $I = U_S / R_S$ [← $U = RI$]{.her}

## 4. Magnetismus

::: grund
**Lorentzkraft:** $\vec{F} = Q (\vec{v} \times \vec{B})$, $\quad \vec{v} \perp \vec{B}$: $F = |Q| v B$

**Kraft auf Leiter:** $\vec{F} = I (\vec{\ell} \times \vec{B})$, $\quad \vec{\ell} \perp \vec{B}$: $F = I \ell B$
:::

Kreisbahn: $r = \dfrac{m v}{|Q| B}$, $\quad f = \dfrac{|Q| B}{2\pi m}$ [← Lorentzkraft = Zentripetalkraft $mv^2/r$]{.her}

Leiterschleife (Radius $r$, $N$ Windungen): $M = 2 N r I \ell B$ [← $F = I\ell B$ auf beide Seiten, Hebelarm $r$]{.her}

::: grund
**Magnetischer Fluss:** $\Phi = \int_A \vec{B} \cdot d\vec{A}$, homogen: $\Phi = B A \cos\alpha$

**Quellenfreiheit:** $\oint_A \vec{B} \cdot d\vec{A} = 0$
:::

::: grund
**Materie:** $\vec{B} = \mu_0 \mu_r \vec{H} = \mu \vec{H}$
:::

Ferromagnete: $\mu_r = 10^2 \dots 10^5$, nicht konstant, $\mu_r = \dfrac{B}{\mu_0 H}$ im Arbeitspunkt. Sättigung ab etwa 1,4 T. Hysterese: Remanenz $B_r$, Koerzitivfeldstärke $H_c$.

::: grund
**Durchflutungsgesetz:**
$$\oint \vec{H} \cdot d\vec{s} = \Theta = \sum I_\text{umschlossen}$$

Spule: $\Theta = N I$
:::

**Gerader Leiter** (Abstand $r$): $H = \dfrac{I}{2\pi r}$, $\quad B = \dfrac{\mu_0}{2\pi} \cdot \dfrac{I}{r}$ [← Durchflutungsgesetz auf Kreis um den Leiter]{.her}

**Zwei parallele Leiter** (Abstand $d$, Länge $\ell$): $\dfrac{F}{\ell} = \dfrac{\mu_0}{2\pi} \cdot \dfrac{I_1 I_2}{d}$; gleichsinnig: Anziehung [← $F = I\ell B$ mit $B$ des geraden Leiters]{.her}

**Lange Spule / Ringkern** (Feldlinienlänge $\ell$): $H = \dfrac{N I}{\ell}$ [← Durchflutungsgesetz, außen $H \approx 0$]{.her}

::: grund
**Magnetischer Kreis:** $\Theta = R_m \cdot \Phi$ (Definition des magnetischen Widerstands $R_m$)
:::

$$R_m = \frac{\ell}{\mu_0 \mu_r A}$$

[← Durchflutungsgesetz $\Theta = H\ell$, $\Phi = BA$, $B = \mu_0\mu_r H$]{.her}

Magnetischer Leitwert: $\Lambda = \dfrac{1}{R_m}$ [← analog zu $G = 1/R$]{.her}

| Elektrischer Kreis | Magnetischer Kreis |
|---|---|
| Spannung $U$ | Durchflutung $\Theta$ |
| Strom $I$ | Fluss $\Phi$ |
| $R = \frac{\ell}{\sigma A}$ | $R_m = \frac{\ell}{\mu_0 \mu_r A}$ |
| $U = R I$ | $\Theta = R_m \Phi$ |

Reihe (gleiches $\Phi$): $R_m$ addieren. Verzweigung: $\Phi = \Phi_1 + \Phi_2$, $\frac{1}{R_m}$ addieren. [← wie Kirchhoff; Verzweigung aus Quellenfreiheit]{.her}

**Eisen mit Luftspalt** $\delta$:
$$R_{m,\text{ges}} = \frac{\ell_E}{\mu_0 \mu_r A} + \frac{\delta}{\mu_0 A} \;\approx\; \frac{\delta}{\mu_0 A} \quad (\mu_r \to \infty)$$

[← $R_m$ von Eisen und Luftspalt in Reihe]{.her}

**Kraft am Luftspalt** (pro Polfläche $A$): $F = \dfrac{B^2 A}{2\mu_0}$ [← Energiedichte $w_m$ (Kap. 5): Spalt um $d\ell$ vergrößern, $F \, d\ell = w_m A \, d\ell$]{.her}

## 5. Elektromagnetische Induktion

::: grund
**Induktionsgesetz:** $U_\text{ind} = -N \dfrac{d\Phi}{dt}$

**Lenz’sche Regel:** Der induzierte Strom wirkt seiner Ursache entgegen.
:::

**Bewegter Leiter** ($\vec{v}$, $\vec{B}$, $\vec{\ell}$ senkrecht): $U_\text{ind} = B \ell v$ [← Induktionsgesetz mit $dA/dt = \ell v$]{.her}

Bewegungsinduktion: $A$ ändert sich. Ruheinduktion: $B$ ändert sich. [← $\Phi = BA$]{.her}

::: grund
**Klemmenspannung der Spule** (Verbraucherzählpfeile): $U = L \dfrac{dI}{dt}$
:::

**Induktivität:** $L = \dfrac{N^2}{R_m}$, $\quad L I = N \Phi$ [← Induktionsgesetz mit $\Phi = NI/R_m$, Vergleich mit $U = L \, dI/dt$]{.her}

**Spule mit Luftspalt:** $L = \dfrac{N^2 \mu_0 A}{\ell_E/\mu_r + \delta} \approx \dfrac{N^2 \mu_0 A}{\delta}$ [← $L = N^2/R_m$, $R_m$ von Eisen und Luftspalt]{.her}

| | Reihe | Parallel |
|---|---|---|
| Spulen | $L_\text{ges} = \sum L_i$ | $\frac{1}{L_\text{ges}} = \sum \frac{1}{L_i}$ |

[← $U = L \, dI/dt$; Reihe: Spannungen addieren sich, parallel: Ströme addieren sich]{.her}

**Energie:** $W_m = \frac{1}{2} L I^2 = \frac{1}{2} \Theta \Phi$ [← $P = UI$ mit $U = L \, dI/dt$ über die Zeit summieren; $LI = N\Phi$]{.her}

**Energiedichte:** $w_m = \frac{1}{2} B H = \dfrac{B^2}{2\mu_0\mu_r}$ [← $W_m = \frac{1}{2} \Theta \Phi$ mit $\Theta = H\ell$, $\Phi = BA$, Volumen $A\ell$]{.her}

**Maxwell’sche Zugspannung:** $\sigma = \dfrac{F}{A} = \dfrac{B^2}{2\mu_0}$ ($\approx 40 \, \text{N}/\text{cm}^2$ bei 1 T) [← Kraft am Luftspalt]{.her}

## 6. Wechselstrom

::: grund
**Sinusgröße:** $u(t) = \hat{U} \sin(\omega t + \varphi_u)$, $\quad \omega = 2\pi f = \dfrac{2\pi}{T}$

**Phasenverschiebung:** $\varphi = \varphi_u - \varphi_i$; $\varphi > 0$: Spannung eilt voraus
:::

::: grund
**Mittelwert:** $\overline{u} = \dfrac{1}{T} \int_0^T u \, dt$

**Effektivwert:** $U = \sqrt{\dfrac{1}{T} \int_0^T u^2 \, dt}$
:::

Sinus: $U = \dfrac{\hat{U}}{\sqrt{2}}$ [← Effektivwert, Mittelwert von $\sin^2$ ist $\frac{1}{2}$]{.her}

**Komplexe Zahlen** ($j^2 = -1$):

- $\underline{z} = a + jb = z \, e^{j\varphi}$, $\quad e^{j\varphi} = \cos\varphi + j \sin\varphi$
- $a = z \cos\varphi$, $\quad b = z \sin\varphi$
- $z = \sqrt{a^2 + b^2}$, $\quad \varphi = \arctan\frac{b}{a}$ (bei $a < 0$: $+180°$)
- Multiplizieren: Beträge mal, Winkel plus. Dividieren: Beträge durch, Winkel minus.
- $\underline{z}^* = a - jb = z \, e^{-j\varphi}$, $\quad \underline{z} \, \underline{z}^* = z^2$
- $j = e^{j90°}$, $\quad \frac{1}{j} = -j$

::: grund
**Komplexer Effektivwert:**
$$u(t) = \sqrt{2} \, U \sin(\omega t + \varphi_u) \;\longleftrightarrow\; \underline{U} = U \, e^{j\varphi_u}$$

Ableiten: Zeiger mal $j\omega$
:::

::: grund
**Impedanz und Admittanz:**
$$\underline{Z} = \frac{\underline{U}}{\underline{I}} = \frac{U}{I} \, e^{j\varphi} = R + jX, \qquad \underline{Y} = \frac{1}{\underline{Z}}$$

Alle Gleichstrom-Regeln gelten komplex: $\underline{U} = \underline{Z} \underline{I}$, $\sum \underline{I} = 0$, $\sum \underline{U} = 0$, Reihe, Parallel, Teiler.
:::

| | $R$ | $L$ | $C$ |
|---|---|---|---|
| $\underline{Z}$ | $R$ | $j\omega L$ | $\frac{1}{j\omega C} = -j\frac{1}{\omega C}$ |
| $\underline{Y}$ | $\frac{1}{R}$ | $\frac{1}{j\omega L}$ | $j\omega C$ |
| $\varphi$ | $0$ | $+90°$ | $-90°$ |
| $\omega \to 0$ | $R$ | Kurzschluss | Unterbrechung |
| $\omega \to \infty$ | $R$ | Unterbrechung | Kurzschluss |

[← Spule: $U = L \, dI/dt$; Kondensator: $Q = CU$, $I = dQ/dt$; Ableiten: mal $j\omega$]{.her}

Blindwiderstand: $X_L = \omega L$, $\quad X_C = -\dfrac{1}{\omega C}$ [← $\underline{Z} = R + jX$]{.her}

**Charakteristik:** $\text{Im}\,\underline{Z} > 0$ induktiv, $< 0$ kapazitiv, $= 0$ ohmsch ($\text{Im}\,\underline{Y}$: umgekehrtes Vorzeichen) [← Winkel von $\underline{Z}$ ist $\varphi$]{.her}

- Reihe: $\underline{Z} = \underline{Z}_1 + \underline{Z}_2$
- Parallel: $\underline{Y} = \underline{Y}_1 + \underline{Y}_2$, $\quad \underline{Z} = \dfrac{\underline{Z}_1 \underline{Z}_2}{\underline{Z}_1 + \underline{Z}_2}$
- Teiler: $\dfrac{\underline{U}_2}{\underline{U}} = \dfrac{\underline{Z}_2}{\underline{Z}_1 + \underline{Z}_2}$

[← Gleichstrom-Regeln komplex]{.her}

RC-Glied: $\dfrac{\underline{U}_a}{\underline{U}_e} = \dfrac{1}{1 + j\omega R C}$ [← komplexer Teiler]{.her}

**Zeigerdiagramm:** Bezugszeiger Reihe: $\underline{I}$, parallel: $\underline{U}$ [← gemeinsame Größe]{.her}

::: grund
**Komplexe Scheinleistung:** $\underline{S} = \underline{U} \, \underline{I}^* = P + jQ$
:::

**Leistung:** [← Realteil, Imaginärteil und Betrag von $\underline{S}$]{.her}

- Wirkleistung $P = U I \cos\varphi$, $\quad [P] = \text{W}$
- Blindleistung $Q = U I \sin\varphi$, $\quad [Q] = \text{var}$
- Scheinleistung $S = U I = \sqrt{P^2 + Q^2}$, $\quad [S] = \text{VA}$

Leistungsfaktor: $\cos\varphi = \dfrac{P}{S}$

$\underline{S} = \underline{Z} \, I^2$, $\quad \underline{I} = \left(\dfrac{\underline{S}}{\underline{U}}\right)^*$ [← $\underline{S} = \underline{U} \, \underline{I}^*$, $\underline{U} = \underline{Z} \, \underline{I}$]{.her}

$Q > 0$ induktiv, $Q < 0$ kapazitiv. An $L$ und $C$: $P = 0$. [← $\varphi$ wie bei $\underline{Z}$]{.her}

**Kompensation** (Kondensator parallel): $Q_C = -Q$, $\quad |Q_C| = U^2 \omega C$ [← $\underline{S} = \underline{U} \, \underline{I}^*$ mit $\underline{I} = j\omega C \, \underline{U}$]{.her}

::: grund
**Resonanz:** $\text{Im}\,\underline{Z} = 0$, also $\varphi = 0$ und $Q = 0$: nur Wirkleistung
:::

Serienkreis: $\underline{Z} = R + j\left(\omega L - \dfrac{1}{\omega C}\right)$, bei $\omega_0$: $Z = R$ minimal [← Impedanzen addieren]{.her}

Parallelkreis: $\underline{Y} = \dfrac{1}{R} + j\left(\omega C - \dfrac{1}{\omega L}\right)$, bei $\omega_0$: $Z = R$ maximal [← Admittanzen addieren]{.her}

Beide: $\omega_0 = \dfrac{1}{\sqrt{LC}}$ [← $\text{Im} = 0$]{.her}

Gemischte Schaltung: $\text{Im}\,\underline{Z}_\text{ges}(\omega_0) = 0$ lösen.

## Andere Schreibweisen im Skript Palme

| Folien | Skript Palme |
|---|---|
| Stromdichte $J$ | $S$ |
| Leitfähigkeit $\sigma$ | $\kappa$ |
| $X_C = -\frac{1}{\omega C}$, $\underline{Z}_C = jX_C$ | $X_C = \frac{1}{\omega C}$, $\underline{Z}_C = -jX_C$ |
| $\underline{Y}_L = \frac{1}{j\omega L}$ | $\underline{Y}_L = -jB_L$, $B_L = \frac{1}{\omega L}$ |
| $D$: elektrische Flussdichte | Verschiebungsdichte |
