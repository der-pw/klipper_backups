# Klipper LED Effects – Voron StealthBurner & Caselight

Modulare LED-Konfiguration für Klipper-basierte 3D-Drucker mit StealthBurner-Toolhead und adressierbarer Bauraumbeleuchtung.

Die Konfiguration verwendet das Plugin [klipper-led_effect](https://github.com/julianschill/klipper-led_effect) und ermöglicht animierte, statusabhängige sowie individuell steuerbare LED-Effekte.

## Features

- Modulare und übersichtliche Konfigurationsstruktur
- Separate Steuerung von Logo, Nozzle und Caselight
- Animierte Startup-Effekte
- Warmweiß pulsierendes StealthBurner-Logo
- Roter Knight-Rider-Effekt mit weichen Übergängen
- Statusabhängige Farben und Animationen
- Warmweiße Bauraumbeleuchtung
- Wartungsmodus mit heller Arbeitsbeleuchtung
- Manuelle Steuerung aller LED-Gruppen
- RGB- und RGBW-Unterstützung
- Kompatibel mit separaten LED-Effekten von Happy Hare

## Voraussetzungen

- Klipper oder Kalico
- Installiertes Plugin `klipper-led_effect`
- Adressierbare RGB- oder RGBW-LEDs
- Geeignete Spannungsversorgung für die LEDs

## Verzeichnisstruktur

```text
printer_data/config/
└── ext_configs/
    └── led-effect/
        ├── hardware.cfg
        ├── toolhead.cfg
        ├── caselight.cfg
        ├── status.cfg
        └── README.md
```

| Datei | Funktion |
|---|---|
| `hardware.cfg` | Hardwaredefinitionen, Pins, LED-Anzahl und Farbkanäle |
| `toolhead.cfg` | StealthBurner-Logo, Nozzle-LEDs und Animationen |
| `caselight.cfg` | Bauraumbeleuchtung und deren Effekte |
| `status.cfg` | Übergeordnete Statusmakros |

## Installation

### 1. LED Effect Plugin installieren

Per SSH mit dem Klipper-Host verbinden und folgende Befehle ausführen:

```bash
cd ~
git clone https://github.com/julianschill/klipper-led_effect.git
cd klipper-led_effect
./install-led_effect.sh
```

### 2. Konfigurationsdateien installieren

Den Ordner `led-effect` in folgendes Verzeichnis kopieren:

```text
~/printer_data/config/ext_configs/
```

### 3. Hardware konfigurieren

Die Datei `hardware.cfg` öffnen und die Hardwaredefinitionen an den eigenen Drucker anpassen.

Die Standardkonfiguration verwendet:

| Eigenschaft | Toolhead | Caselight |
|---|---|---|
| Name | `sb_leds` | `caselight` |
| Pin | `EBBCan:PD3` | `PB0` |
| LED-Anzahl | 3 | 36 |
| Farbreihenfolge | GRBW | GRB |

Die Zuordnung der StealthBurner-LEDs erfolgt über deren Position innerhalb der LED-Kette:

- LED 1: StealthBurner-Logo
- LED 2: Nozzle links
- LED 3: Nozzle rechts

Pins, LED-Anzahl und Farbreihenfolge müssen mit der tatsächlich verbauten Hardware übereinstimmen.

### 4. Konfiguration einbinden

Folgende Zeile in der `printer.cfg` ergänzen:

```ini
[include ext_configs/led-effect/*.cfg]
```

Sicherstellen, dass keine gleichnamigen LED-Definitionen oder G-Code-Makros mehrfach eingebunden werden.

### 5. Klipper neu starten

```gcode
RESTART
```

Nach erfolgreichem Start werden die konfigurierten Startup-Animationen automatisch aktiviert.

## Statusmakros

Die Statusmakros können direkt über die Klipper-Konsole ausgeführt oder in eigene G-Code-Makros integriert werden.

| Makro | Funktion |
|---|---|
| `STATUS_OFF` | Alle Toolhead- und Caselight-LEDs ausschalten |
| `STATUS_READY` | Drucker betriebsbereit |
| `STATUS_BUSY` | Drucker beschäftigt |
| `STATUS_HEATING` | Aufheizen |
| `STATUS_COOLING` | Abkühlen |
| `STATUS_HOMING` | Referenzfahrt |
| `STATUS_LEVELING` | Gantry- oder Bett-Leveling |
| `STATUS_MESHING` | Bed-Mesh-Kalibrierung |
| `STATUS_CALIBRATING_Z` | Z-Kalibrierung |
| `STATUS_CLEANING` | Düsenreinigung |
| `STATUS_PRINTING` | Aktiver Druck |
| `STATUS_PART_READY` | Druck abgeschlossen |
| `STATUS_MAINTENANCE` | Wartungsbeleuchtung |

Die Statusmakros steuern ausschließlich die Beleuchtung. Sie führen keine Bewegungen aus und verändern keine Heizertemperaturen.

## Manuelle LED-Steuerung

### Toolhead

| Makro | Funktion |
|---|---|
| `SET_LOGO_LEDS_ON` | Logo einschalten |
| `SET_LOGO_LEDS_OFF` | Logo ausschalten |
| `SET_NOZZLE_LEDS_ON` | Nozzle-Beleuchtung einschalten |
| `SET_NOZZLE_LEDS_OFF` | Nozzle-Beleuchtung ausschalten |

### Caselight

| Makro | Funktion |
|---|---|
| `SET_CASELIGHT_LEDS_ON` | Gedimmtes Warmweiß |
| `SET_CASELIGHT_LEDS_FULL` | Helles Warmweiß |
| `SET_CASELIGHT_LEDS_OFF` | Bauraumbeleuchtung ausschalten |
| `SET_CASELIGHT_GRADIENT` | Animierter Rot-Grün-Farbverlauf |

## Startup-Animation

Beim Start von Klipper werden zwei unabhängige Animationen aktiviert.

### StealthBurner-Logo

Das Logo pulsiert warmweiß mit einer dauerhaft sichtbaren Grundbeleuchtung.

```ini
layers:
    breathing 2.40 0 add (0.12, 0.04, 0.00, 0.25)
    static    0.00 0 top (0.02, 0.01, 0.00, 0.05)
```

### Nozzle-LEDs

Die Nozzle-LEDs erzeugen einen roten Knight-Rider-Effekt mit fließenden Helligkeitsübergängen.

```ini
layers:
    gradient 0.35 1 top (0.30, 0, 0, 0),(0, 0, 0, 0)
```

Die Startup-Animationen bleiben aktiv, bis ein anderes Makro die Steuerung der entsprechenden LEDs übernimmt.

## Wartungsmodus

Der Wartungsmodus stellt eine helle Arbeitsbeleuchtung für Reinigungs-, Einstellungs- und Wartungsarbeiten bereit.

```gcode
STATUS_MAINTENANCE
```

Dabei werden folgende Effekte aktiviert:

- StealthBurner-Logo in Dunkelrot
- Nozzle-Beleuchtung mit 100 % Weißkanal
- Helle warmweiße Bauraumbeleuchtung

Die maximale Helligkeit kann in `toolhead.cfg` und `caselight.cfg` individuell angepasst werden.

## Integration in eigene Makros

Die Statusmakros lassen sich an beliebigen Stellen innerhalb eigener Klipper-Makros aufrufen.

Beispielsweise:

```gcode
STATUS_HEATING
```

während des Aufheizens,

```gcode
STATUS_PRINTING
```

unmittelbar vor Druckbeginn oder

```gcode
STATUS_READY
```

nach Abschluss eines Vorgangs.

Die automatische Zuordnung zu Druckerzuständen erfolgt durch die Integration in die entsprechenden Drucker- und Start-/End-Makros.

## Effekte individuell anpassen

Alle Farben, Animationen und Geschwindigkeiten können direkt in den jeweiligen Konfigurationsdateien angepasst werden.

Der grundsätzliche Aufbau eines Effekt-Layers lautet:

```text
Effekt Geschwindigkeit Cutoff Blending Farbpalette
```

Unterstützte Effekte sind unter anderem:

| Effekt | Beschreibung |
|---|---|
| `static` | Statische Beleuchtung |
| `breathing` | Pulsierende Beleuchtung |
| `gradient` | Animierter Farbverlauf |
| `linearFade` | Fließender Farbwechsel |
| `cylon` | Knight-Rider-Lauflicht |
| `comet` | Lauflicht mit Schweif |
| `chase` | Mehrere aufeinanderfolgende Lauflichter |
| `twinkle` | Zufällig aufleuchtende LEDs |
| `fire` | Simulierter Flammeneffekt |
| `temperature` | Temperaturabhängige Beleuchtung |
| `progress` | Darstellung des Druckfortschritts |

### Farbdefinitionen

Die Farbwerte liegen jeweils zwischen `0.0` und `1.0`.

```text
RGB:  (Rot, Grün, Blau)
RGBW: (Rot, Grün, Blau, Weiß)
```

Beispiele:

| Farbe | RGBW-Wert |
|---|---|
| Dunkelrot | `(0.15, 0, 0, 0)` |
| Grün | `(0, 0.3, 0, 0)` |
| Blau | `(0, 0, 0.3, 0)` |
| Warmweiß | `(0.12, 0.04, 0, 0.25)` |
| Neutralweiß | `(0, 0, 0, 0.4)` |
| Aus | `(0, 0, 0, 0)` |

## Happy Hare Kompatibilität

Die LED-Konfiguration ist für den parallelen Betrieb mit Happy Hare ausgelegt.

Die einzelnen Effekte werden mit `REPLACE=1` aktiviert:

```gcode
SET_LED_EFFECT EFFECT=sb_logo_printing REPLACE=1
```

Dadurch werden nur Effekte ersetzt, die dieselben LEDs verwenden. Separate LED-Ketten, beispielsweise für MMU-Gates, bleiben unberührt.

Auf globale Aufrufe von `STOP_LED_EFFECTS` wird bewusst verzichtet.

## Hinweise

- Die elektrische Belastbarkeit der LED-Spannungsversorgung muss berücksichtigt werden.
- Die maximale Helligkeit gegebenenfalls reduzieren.
- Die tatsächliche Farbdarstellung hängt von den verwendeten LEDs ab.
- Die Konfiguration ist nicht an eine bestimmte Druckergröße gebunden.
- Nach Änderungen an den Effektdefinitionen ist ein Klipper-Neustart erforderlich.

## Credits & Dokumentation

- [Klipper LED Effect – Julian Schill](https://github.com/julianschill/klipper-led_effect)
- [LED Effect Documentation](https://github.com/julianschill/klipper-led_effect/blob/master/docs/LED_Effect.md)
- [Voron Design](https://vorondesign.com/)
- [Happy Hare](https://github.com/moggieuk/Happy-Hare)
- Urufu_Shinjiro und ChristianN für die ursprünglichen StealthBurner-Status-Effekte.