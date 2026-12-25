# Happy Hare v3 → v4.3.0 auf Voron24

Die historischen Werte stammen aus [GitHub-Commit 22a590eca141c7213757544a35269e32f85518ed](https://github.com/der-pw/klipper_backups/commit/22a590eca141c7213757544a35269e32f85518ed). Die Zielversion ist [Happy Hare v4.3.0](https://github.com/moggieuk/Happy-Hare/releases/tag/v4.3.0) auf Branch `main`.

## Zuordnung der Einstellungen

| Alte Einstellung | Alter Wert | Aktive v4-Einstellung auf der Festplatte | Status |
|---|---|---|---|
| Lane-Umweltsensoren | BME280, Adresse 118, Software-I²C PB3/PB4 auf allen vier EBB42 | Vier `unit0_Env*`-Blöcke in `mmu_hardware_unit0.cfg` mit denselben Sensoren, Adressen und Pins | Übernommen |
| `bme280_report_time` | 120 s | Der installierte Kalico-Treiber hat ein festes Intervall und kennt diese Option nicht | Entfallen |
| MCU-Zuordnung | `mmu0` bis `mmu3`, `can0` | `unit0_gate0` bis `unit0_gate3`, alle vier UUIDs und `can0` stimmen mit der Referenz überein | Umbenannt |
| Gear-Pins und TMC2209 | DIR invertiert, 0,9 A Run, 0,10 A Hold, Interpolation aktiv, 0,110 Ω, SpreadCycle | Vier invertierte DIR-Pins. Die vorhandenen Treiberwerte wurden verifiziert | Übernommen |
| Gear-Basis-Rotationsdistanz | 22,725 mm | `rotation_distance: 22.725` | Übernommen |
| Gear-Kalibrierung pro Lane | 22,2482 / 22,1228 / 22,3387 / 22,4729 mm | `mmu_unit0_gear_rotation_distances` | Umbenannt |
| Bowden-Kalibrierung und Referenz | 1132,5 / 1035,8 / 1058,3 / 1134,4 mm ab `mmu_gear` | `mmu_unit0_bowden_lengths` und `mmu_unit0_bowden_home = 'mmu_exit'` am selben physischen Post-Gear-Sensor | Umbenannt |
| PSF-Kalibrierung | Compression 0,9956, Tension 0,0240, Neutral 0,5098 | `[mmu_buffer unit0]` mit `analog_max_compression`, `analog_max_tension`, `analog_neutral_point`. ADC bleibt PA3 an Lane 0 | Umbenannt |
| PSF-Regelung | Puffer 16/16 mm, Boost 5 %, Extrude Threshold 4 mm | v4-Puffer- und Einheitsparameter mit denselben Werten | Übernommen |
| Pre- und Post-Gear | PB7 bzw. PB5 mit Pull-up je Lane | `mmu_entry_switch_pin_*` und `mmu_exit_switch_pin_*` | Umbenannt |
| Extruder- und Toolhead-Sensoren | `^EBBCan:PB6` bzw. `^EBBCan:PB5` | `[mmu_toolhead default]` mit beiden Pins | Übernommen |
| Toolhead-Geometrie und Restfilament | 79 / 68 / 9 / 13 mm | `toolhead_extruder_to_nozzle`, `toolhead_sensor_to_nozzle`, `toolhead_entry_to_extruder`, `toolhead_residual_filament` | Übernommen |
| Homing und Filamenttransport | Extruder-Endstop, 400/250 mm Homing-Limits, 600 mm Gate-Homing/Preload, fünf Versuche, 100 mm Eject | v4-Homing und -Preload an den bestätigten Sensoren. Extruder-Lade-, Entlade-, Sync- und Homing-Geschwindigkeiten aus v3 | Übernommen |
| Gate-Parkabstand und Preload-Parkabstand | Je +2 mm Rückzug | Je −2 mm durch die v4-Vorzeichenkonvention | Ersetzt |
| `gate_unload_buffer` | 100 mm | `bowden_unload_homing_buffer: 100` | Umbenannt |
| EndlessSpool, Bypass und variable Bowden-Längen | EndlessSpool aktiv mit Gruppen 0/1/2/3, Bypass und variable Längen aktiv | Konfiguration und Gruppen übernommen. Historische Filamentposition, Statistiken und Auswahl wurden nicht als aktueller Gerätezustand übernommen | Übernommen |
| Crossbow `_MMU_CUT_TIP` | Blade 58,8 mm, Y-Achse, Pin (0,199), Anschlag (0,5; 215), Parkabstand −2 mm, XY-Strom 160 % | Toolhead-Cutter mit denselben Werten. EREC ist inaktiv | Übernommen |
| Crossbow-Bewegungsprofil | Travel/Fast/Slow 300/120/10 mm/s, Retract 20 mm, Rip 2 mm bei 8 mm/s, Pushback 35 mm, Evacuate 300 mm/s | Vollständiger Satz der v3-Cutter-Variablen in `_MMU_CUT_TIP_VARS`. V4-Optionen für einen Schnitt und einen Cutter hinter dem Extruder | Übernommen |
| Blobifier-Tray und Kübel | Manual-Stepper TMC2209, Pins PE2/!PE3/!PD4/^!PG14, UART PE1, Kübel ^PG15 | v4-Stepper-Hardware mit den Referenzwerten, 0,6/0,1 A, 62,83 mm sowie geschütztem Kübelzähler-Reset | Übernommen |
| Blobifier-Geometrie | Toolhead 39/36 mm, Tray-Top 4,8 mm, Tray 0–20 mm, Bürstenbeginn 88 mm, Breite 34 mm, Z 1 mm | `_BLOBIFIER_VARS` mit diesen Geometriewerten und der bisherigen Tray-Geschwindigkeit von 110 mm/s | Übernommen |
| Blobifier `skew_correction` | 0,1 mm Zusatzabstand an Purge-Reihe, Bürste und Shaker | Bisherige effektive Positionen durch `y_offset: 8.1`, `brush_y_offset: 12.1`, `shaker_pos_x: 1.1` | Ersetzt |
| Blobifier `brush_exit_x` | Absolute Ausfahrposition X132 | v4 verwendet eine linksseitige `brush_clearance_x` von standardmäßig 20 mm. Die neue Bahn ist am Drucker zu prüfen | Noch zu prüfen |
| Blobifier-Purge | 400 mm/min, mindestens 80 mm, höchstens 150 mm je Blob, Modifikator 1,0 | Dieselben Grenzwerte und Geschwindigkeit, `purge_volume_multiplier: 1.0` | Übernommen |
| Blobifier-Fallback ohne Purge-Matrix | 200 mm plus vom alten Makro berechnete Rest-/Retract-Länge | Nach Freigabe v4-Purge-Berechnung mit Mindestlänge 80 mm und ohne zusätzlichen 200-mm-Fallback | Ersetzt |
| Blobifier-Shaker | Aktiv, zehn Shakes, Beschleunigung 10000, Frequenz 0,95, Z 5 mm | In `_BLOBIFIER_VARS` übernommen. X berücksichtigt den früheren Zusatzabstand | Übernommen |
| Blobifier-Firmwarewahl | `firmware: kalico` | v4 erkennt Kalico selbst | Ersetzt |
| NeoPixel | Je zwei GRBW-Pixel auf PD3. Exit 1, Entry 2, 15 fps. Start und Animation aus | Je Lane wieder zwei Pixel mit alter Segment- und Startlogik. Drei Effektnamen an vorhandene v4-Effekte angepasst | Übernommen |
| Eject-Taster | PB6 ohne Pin-Modifikatoren, Sperre während des Druckens | Gleiche Pins und Sperre. Makro ruft `MMU_EJECT UNIT=unit0 LGATE=…` auf | Übernommen |
| MCU-Lüfter | MCU-Temperatur, 39 °C Ein, 37 °C Aus, Intervall 5 s | Nativer v4-Fan-Manager mit denselben Schwellen. Die Bedienmakros für Ein, Aus und Force sind v4-Wrapper | Ersetzt |
| Eigene Makros, Parkpositionen und Hooks | QGL vor MMU-Start, Parkpositionen, Speed-Test, Bulk-Bowden-Kalibrierung, zusätzliche LED-Effekte | In v4-Makrovariablen und `voron24_emu_extensions.cfg`. Speed-Test und Kalibrierung verwenden die v4-Einheitsstruktur | Übernommen |

## Prüfung und Sicherungen

- Kalicos Parser hat die vollständige Include-Kette mit 329 Sektionen eingelesen. 183 Jinja-Vorlagen wurden kompiliert. Die geänderten Pinzuordnungen und erwarteten Schlüssel wurden statisch verifiziert.
- Der isolierte Happy-Hare-Software-Simulator startete mit vier EMU-Lanes. Nur in seiner temporären Kopie wurde der Toolhead-MCU-Name auf das Simulator-Äquivalent `THR` umgestellt. Der Simulator belegt keine elektrische Funktion oder mechanische Freigängigkeit.
- Vor jeder Dateiänderung wurde das Original unter `/home/patrick/printer_data/config/HH-backups/manual-v4-migration-20261225T201125Z/` gesichert. Dort liegen auch die einzelnen `changes.diff` und das Simulatorprotokoll.
- Die alte I²C-Störung ist weiterhin der laufende Klipper-Zustand. Der Prozess wurde seit dem Einlesen der alten Konfiguration nicht neu gestartet.

- Die geprüften menuconfig-Optionen wurden in `mmu/.mmu_config` übernommen. Individuelle G-Code-Hooks, LED-Effekte, Kübelmeldungen und die in der aktuellen Sensorwahl ausgeblendeten Homing-Werte sind in den aktiven `.cfg`-Dateien dokumentiert.

## Vor dem ersten Neustart

Happy Hare v4.3.0 führt beim Start mit aktiviertem Blobifier `BLOBIFIER_INIT` aus. Der Stepper-Tray referenziert sich und fährt automatisch aus und wieder ein. Diese Bewegung ist Teil der ausstehenden Freigabe. Die Crossbow- und Bürstenbahn, Eject-Taster, reale Sensorwerte und Filamentbewegungen wurden noch nicht am Drucker getestet.

