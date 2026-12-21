---
marp: true
theme: hm
paginate: true
language: de
footer: Programmieren – D. Straub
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

# Programmieren – 11. Zahlensysteme

**Ingenieurinformatik Teil 1, Wintersemester 2026/27**

David Straub

### Warm-up: Was gibt der Code aus?

Aufschreiben, dann ausführen:

```python
x = [0, 1, 2]
y = []
for wert in x:
    y.append(wert ** 2)
print(y)
```

### Heute lernen Sie

- Wie Computer Zahlen speichern: **Bits, Bytes, Binärsystem**
- Umrechnen: **binär, dezimal, hexadezimal**, auf Papier und mit einer eigenen Funktion
- Wie ein `float` im Speicher liegt: der Standard **IEEE 754**
- Warum Kommazahlen im Rechner oft nicht exakt sind und wie Sie sie richtig vergleichen

## Bits und Bytes

### Alles ist 0 oder 1

- Ein **Bit**: die kleinste Speichereinheit, `0` oder `1`
- Ein **Byte**: 8 Bit
- Mit $n$ Bit lassen sich $2^n$ verschiedene Werte darstellen, z. B. die Zahlen $0$ bis $2^n - 1$
- 1 Byte: $2^8 = 256$ Werte, also 0 bis 255

Kurze Frage: Eine Ganzzahl wird mit 8 Byte gespeichert. Wie viele unterschiedliche Werte lassen sich damit darstellen?

### Das Stellenwertsystem

Dezimal (Basis 10), so lesen Sie Zahlen seit der Grundschule:

$$257 = 2 \cdot 100 + 5 \cdot 10 + 7 \cdot 1$$

Binär (Basis 2), dasselbe Prinzip mit anderen Stellenwerten:

$$1101_2 = 1 \cdot 8 + 1 \cdot 4 + 0 \cdot 2 + 1 \cdot 1 = 13$$

Stellenwerte von rechts: 1, 2, 4, 8, 16, 32, 64, 128, …

### Binär → Dezimal

$$110011_2 = ?$$

| Stellenwert | 32 | 16 | 8 | 4 | 2 | 1 |
|---|---|---|---|---|---|---|
| Ziffer | 1 | 1 | 0 | 0 | 1 | 1 |

$$32 + 16 + 2 + 1 = 51$$

Addiert werden die Stellenwerte, an denen eine `1` steht.

### Dezimal → Binär

$45 = \;?_2$: fortgesetzt durch 2 teilen, **Reste notieren**

| | | Rest |
|---|---|---|
| 45 : 2 | = 22 | **1** |
| 22 : 2 | = 11 | **0** |
| 11 : 2 | = 5 | **1** |
| 5 : 2 | = 2 | **1** |
| 2 : 2 | = 1 | **0** |
| 1 : 2 | = 0 | **1** |

Reste **von unten nach oben** lesen: $101101_2$. Probe: $32+8+4+1 = 45$ ✓

### Auf Papier: ins Binärsystem (4 min)

Rechnen Sie um, **mit allen Zwischenschritten**:

$$123_{10} = \;?_2$$

Machen Sie dann die Probe: Rechnen Sie Ihr Ergebnis zurück ins Dezimalsystem.

### Ganzzahlig teilen mit `//`

`//` teilt und lässt die Nachkommastellen weg, `%` liefert den Rest:

```python
print(45 // 2)
print(45 % 2)
```

Das ist genau die erste Zeile der Tabelle: 45 : 2 = 22, Rest 1.

`str` macht aus einer Zahl einen String, den Sie verketten können:

```python
print(str(45 % 2) + "01")
```

### Programmieraufgabe: `binaer(n)` (7 min)

Die Funktion bekommt eine ganze Zahl `n` größer als 0 und gibt ihre Binärdarstellung als String zurück.

```python
def binaer(n):
    ziffern = ""
    # Ihr Code
    return ziffern

print(binaer(45))
```

- Erwartete Ausgabe: `101101`
- Überlegen Sie zuerst: Wann ist das Verfahren fertig? Auf welcher Seite kommt der neue Rest dazu?
- Testen Sie auch mit 123

### Hexadezimal: Basis 16

- Ziffern: `0` bis `9`, dann `A` (10) bis `F` (15)
- Stellenwerte: 1, 16, 256, …

$$2A_{16} = 2 \cdot 16 + 10 = 42$$

Rückwärts: $123_{10} = 7 \cdot 16 + 11 \rightarrow 7B_{16}$

### Auf Papier: ins Dezimalsystem (3 min)

$$AAA_{16} = \;?_{10}$$

Zur Übersetzung der Ziffern:

| Hex | 0…9 | A | B | C | D | E | F |
|---|---|---|---|---|---|---|---|
| Dezimal | 0…9 | 10 | 11 | 12 | 13 | 14 | 15 |

Zusatz: $255_{10} = \;?_{16}$

### Binär ↔ Hexadezimal: Vierergruppen

| Binär | Hex | Binär | Hex | Binär | Hex | Binär | Hex |
|---|---|---|---|---|---|---|---|
| 0000 | 0 | 0100 | 4 | 1000 | 8 | 1100 | C |
| 0001 | 1 | 0101 | 5 | 1001 | 9 | 1101 | D |
| 0010 | 2 | 0110 | 6 | 1010 | A | 1110 | E |
| 0011 | 3 | 0111 | 7 | 1011 | B | 1111 | F |

**4 Bit ergeben genau eine Hex-Ziffer.** Von **rechts** in Vierergruppen teilen, links mit Nullen auffüllen:

$$1011010110_2 = 0010\,1101\,0110_2 = 2D6_{16}$$

Probieren Sie es mit Ihrem Ergebnis für $123_{10}$: Kommt $7B_{16}$ heraus?

### Farbcodes entschlüsseln (4 min)

Farben auf Webseiten und in Zeichenprogrammen: `#RRGGBB`

- Je zwei Hex-Ziffern für **R**ot, **G**rün und **B**lau, also je 1 Byte
- `00`: Farbanteil aus, `FF`: volle Helligkeit

Gegeben ist der Farbcode `#FC5555`.

1. Berechnen Sie die drei Werte für Rot, Grün und Blau als Dezimalzahlen
2. Welche Farbe ergibt sich ungefähr?

Zusatz: `#007CB0`

### Farbcodes am Rechner prüfen

Zeichnen Sie beide Farben als dicke Linien. Passt das zu Ihren Zahlen?

```python
import matplotlib.pyplot as plt

plt.plot([0, 1], [2, 2], color="#FC5555", linewidth=40)
plt.plot([0, 1], [1, 1], color="#007CB0", linewidth=40)
plt.ylim(0, 3)
plt.show()
```

Ändern Sie einen der Codes so, dass ein reines Grün entsteht.

### Umrechnen mit Python

```python
print(0b101010)
print(0x2A)
print(bin(42))
print(hex(42))
print(int("101010", 2))
print(int("2A", 16))
```

- `0b` kennzeichnet Binärzahlen, `0x` Hexadezimalzahlen
- `bin` und `hex` liefern **Strings**
- Kontrollieren Sie damit Ihre Ergebnisse vom Papier

### Datentypen und ihre Wertebereiche

| Typ | Speicher | Wertebereich |
|---|---|---|
| `uint8` | 1 Byte | 0 bis 255 |
| `int8` | 1 Byte | −128 bis 127 |
| `int16` | 2 Byte | −32 768 bis 32 767 |
| `int32` | 4 Byte | etwa ±2,1 Milliarden |
| `float64` | 8 Byte | Kommazahlen, etwa ±1,8 · 10³⁰⁸ |

- Mit Vorzeichen steht die Hälfte der Bitmuster für negative Zahlen
- Diese Typen begegnen Ihnen bei Messgeräten, Mikrocontrollern und Dateiformaten
- In Python ist `float` ein `float64`; `int` belegt so viel Speicher, wie die Zahl braucht

## Kommazahlen im Binärsystem

### Stellen hinter dem Komma

Vor dem Komma: 1, 2, 4, 8, … **Hinter** dem Komma geht es genauso weiter:

$$\tfrac{1}{2}, \tfrac{1}{4}, \tfrac{1}{8}, \tfrac{1}{16}, \ldots$$

$$0{,}25_{10} = 0{,}01_2 \qquad 0{,}75_{10} = 0{,}11_2 \qquad 0{,}625_{10} = 0{,}101_2$$

### Auf Papier: eine Binärkommazahl (2 min)

$$110{,}011_2 = \;?_{10}$$

Schreiben Sie das Ergebnis als Kommazahl.

### Eine Kommazahl umrechnen

$$257{,}25_{10} = \;?_2$$

**Vorkomma** 257: teilen mit Rest, wie eben → $100000001_2$

**Nachkomma** 0,25: fortgesetzt **verdoppeln**, die Vorkommastelle notieren, nur mit dem **Nachkommateil** weiterrechnen:

| | | Vorkomma |
|---|---|---|
| 0,25 · 2 | = 0,5 | **0** |
| 0,5 · 2 | = 1,0 | **1**, Rest 0, fertig |

Von oben lesen: $0{,}01_2$. Zusammen: $257{,}25_{10} = 100000001{,}01_2$

### Warum ist 0,1 im Computer nicht exakt 0,1?

Dasselbe Verfahren für $0{,}1_{10}$:

| | | Vorkomma |
|---|---|---|
| 0,1 · 2 | = 0,2 | 0 |
| 0,2 · 2 | = 0,4 | 0 |
| 0,4 · 2 | = 0,8 | 0 |
| 0,8 · 2 | = 1,6 | 1, weiter mit 0,6 |
| 0,6 · 2 | = 1,2 | 1, weiter mit 0,2 |
| 0,2 · 2 | = … | **wieder 0,2: Zyklus!** |

$$0{,}1_{10} = 0{,}0\overline{0011}_2 \quad \text{(unendlich periodisch)}$$

Der Computer speichert endlich viele Stellen. **0,1 ist im Rechner nie exakt 0,1**

### 🗳️ Welche Zahl kann der Computer exakt speichern?

A) 0,2

B) 0,375

C) 0,6

D) 0,7

### Auf Papier: sechs Nachkommastellen (4 min)

$$12{,}3_{10} = \;?_2$$

Sechs Nachkommastellen genügen. Schreiben Sie alle Zwischenschritte auf.

### Gleitkommazahlen: IEEE 754

Im Dezimalsystem kennen Sie die wissenschaftliche Schreibweise:

$$0{,}00042 = 4{,}2 \cdot 10^{-4} \qquad \text{in Python: } \texttt{4.2e-4}$$

Eine **Gleitkommazahl** (*floating-point number*) macht dasselbe mit Basis 2:

$$\pm\, 1{,}\text{Mantisse} \cdot 2^{\text{Exponent}}$$

**Mantisse** (*mantissa*): die Binärstellen nach dem Komma

Der Standard **IEEE 754** legt fest, wie ein `float` die 64 Bit aufteilt:

![w:1050](assets/ieee754-float64.svg)

### Beispiel: 0,75 als `float`

$$0{,}75_{10} = 0{,}11_2 = 1{,}1_2 \cdot 2^{-1}$$

| Bestandteil | Wert | Gespeicherte Bits |
|---|---|---|
| Vorzeichen | + | `0` |
| Exponent | −1 | `01111111110` (−1 + 1023 = 1022) |
| Mantisse | 1 (nach dem Komma) | `1000…0` (52 Stellen) |

- Vor dem Komma steht immer eine `1`, deshalb wird sie nicht gespeichert
- Ausnahme ist die Zahl 0: Sie hat ein eigenes Bitmuster aus lauter Nullen
- Zum Exponenten wird 1023 addiert, damit auch negative Exponenten ohne Vorzeichen gespeichert werden können

### Auf Papier: Gleitkommazahlen (3 min)

1. Schreiben Sie $6{,}5_{10}$ in der Form $1{,}\ldots_2 \cdot 2^{\text{Exponent}}$
2. Wie viele verschiedene `float`-Zahlen kann es höchstens geben? Eine Zweierpotenz genügt

### 0,1 als `float`

$$0{,}1_{10} = 0{,}0\overline{0011}_2 = 1{,}1001\,1001\,1001\ldots_2 \cdot 2^{-4}$$

- Die Mantisse hat nur **52 Stellen**, die Ziffernfolge ist aber unendlich
- Gespeichert wird die gerundete Zahl

```python
print(f"{0.1:.20f}")
```

### Genauigkeit und Grenzen

| | `float32` | `float64` (Python) |
|---|---|---|
| Vorzeichen, Exponent, Mantisse | 1 + 8 + 23 Bit | 1 + 11 + 52 Bit |
| Genauigkeit | etwa 7 Dezimalstellen | etwa 16 Dezimalstellen |
| Größte Zahl | etwa 3,4 · 10³⁸ | etwa 1,8 · 10³⁰⁸ |

Die Mantisse bestimmt die **Genauigkeit**, der Exponent den **Wertebereich**.

Einige Bitmuster sind für besondere Werte reserviert: `inf` (unendlich) und `nan` (*not a number*, keine gültige Zahl).

### Vorhersage: Grenzen von `float` (2 min)

Aufschreiben, dann ausführen:

```python
print(1e16 + 1 == 1e16)
gross = 1e308 * 10
print(gross)
print(gross - gross)
```

## Rechnen mit Kommazahlen

### Vorhersage: Rechnen mit Kommazahlen (1 min)

Aufschreiben, dann ausführen:

```python
print(0.1 + 0.2 == 0.3)
print(0.1 + 0.2)
```

### Die Ladeschleife aus Woche 5

```python
ladezustand = 0.0
while ladezustand != 1.0:
    ladezustand = ladezustand + 0.1
```

- Jeder Schritt addiert nicht genau 0,1, sondern die nächstgelegene speicherbare Zahl
- Nach zehn Schritten steht in `ladezustand` fast 1,0, aber nicht **exakt** 1,0
- Die Bedingung bleibt `True`, die Schleife läuft endlos

### Achtung typischer Fehler

```python
ladezustand = 0.0
schritte = 0
while ladezustand < 1.0:
    ladezustand = ladezustand + 0.1
    schritte += 1
print(schritte, ladezustand)
```

- `<` statt `!=` beendet die Schleife zwar, aber erst nach **11** Schritten bei `1.0999999999999999`
- Nach zehn Schritten steht dort `0.9999999999999999`, und das ist kleiner als 1,0

### Und wie macht man es richtig?

Kommazahlen mit **Toleranz** vergleichen statt mit `==`. `abs` liefert den Betrag, `1e-9` ist $10^{-9}$:

```python
a = 0.1 + 0.2
if abs(a - 0.3) < 1e-9:
    print("praktisch gleich")
```

Schritte mit **ganzen Zahlen** zählen, wie in Woche 5. Ganze Zahlen sind exakt:

```python
prozent = 0
while prozent < 100:
    prozent = prozent + 10
ladezustand = prozent / 100
```

### Erklär-Aufgabe (3 min, auf Papier)

Dieses Skript gibt `10029.999999999996362` aus. Erklären Sie in zwei Sätzen, warum eine „krumme“ Zahl erscheint:

```python
x = 100.3
summe = 0
for i in range(100):
    summe += x
print(f"{summe:.15f}")
```

### So üben Sie Umrechnungen

- KI-Quizze auf **OneTutor**: https://link.hm.edu/vkej
- Oder mit einem Chatbot: Lassen Sie sich Umrechnungsaufgaben stellen und Ihre Lösungen prüfen

### Mini-Check

Ohne Computer:

1. Wie viele Werte lassen sich mit 10 Bit darstellen?
2. $1010_2$: dezimal?
3. $1011\,1110_2$: hexadezimal?
4. Aus welchen drei Teilen besteht ein `float`?
5. Warum ist 0,1 binär nicht exakt darstellbar? Ein Satz
6. Wie prüft man zwei Kommazahlen auf „gleich“?

### Schöne Ferien! 🎄

Nach den Ferien: **Eigene Datentypen mit Klassen** und der Semesterrückblick

- Üben: KI-Quizze auf OneTutor: https://link.hm.edu/vkej
- Fragen: auch in den Ferien im Matrix-Chat

## Zusatz

### Zusatz: Kilobyte und Kibibyte

| Basis 10 | | Basis 2 | |
|---|---|---|---|
| 1 kB | 10³ Byte | 1 KiB | 2¹⁰ = 1024 Byte |
| 1 MB | 10⁶ Byte | 1 MiB | 2²⁰ Byte |
| 1 GB | 10⁹ Byte | 1 GiB | 2³⁰ Byte |
| 1 TB | 10¹² Byte | 1 TiB | 2⁴⁰ Byte |

Eine Festplatte mit 1 TB, umgerechnet in GiB:

```python
print(10**12 / 2**30)
```

Windows rechnet in GiB, schreibt aber „GB“: Die 1-TB-Festplatte hat dort nur etwa 931 „GB“.

### Zusatz: über das Binärsystem ins Hexadezimalsystem

Rechnen Sie zuerst ins Binärsystem um, dann mit Vierergruppen ins Hexadezimalsystem:

$$2000_{10} = \;?_2 = \;?_{16}$$
