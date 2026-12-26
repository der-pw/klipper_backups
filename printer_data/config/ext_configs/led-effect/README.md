# LED effect – Voron 2.4

Basis: der-pw/klipper_backups, v24695, Commit f27ac65a584daac86335467de993a96593330a6b.

## Installation
1. Backup der bisherigen Config erstellen. Ordner `led-effect` nach `printer_data/config/ext_configs/` kopieren.
2. In printer.cfg die beiden alten Includes ersetzen:

   ```ini
   [include ext_configs/led-effect/*.cfg]
   ```

   Entfernen: [include ext_configs/leds_toolhead.cfg] und [include ext_configs/leds_caselight.cfg].
3. Die alten leds_toolhead.cfg und leds_caselight.cfg sowie den nicht eingebundenen Ordner lights/ aus ext_configs entfernen oder außerhalb des Config-Ordners archivieren.
4. In macros/a_other.cfg den MAINTENANCE-Block ersetzen:

   ```ini
   [gcode_macro MAINTENANCE]
   description: Move toolhead to maintenance position
   gcode:
       _CG28
       STATUS_MAINTENANCE
       G90
       G1 X110 Y120 Z105 F1000
       TURN_OFF_HEATERS
       M107
   ```

   Bestehende Koordinaten und Bewegungslogik unverändert. STATUS_MAINTENANCE kommt nach _CG28, weil Homing/QGL sonst den Lichtstatus überschreiben könnte. LIGHT_ON/OFF/TOGGLE bleiben in a_other.cfg (Home Assistant).
5. RESTART. Im Leerlauf ohne Bewegung einzeln prüfen: STATUS_READY, STATUS_HOMING, STATUS_PRINTING, SET_CASELIGHT_LEDS_OFF, SET_CASELIGHT_LEDS_ON, SET_CASELIGHT_GRADIENT, STATUS_MAINTENANCE, SET_NOZZLE_LEDS_OFF, STATUS_OFF, STATUS_READY.

## Änderungen
- Alle aktiven Effekte, Makronamen, Pins, LED-Anzahlen und Startfarben beibehalten.
- Homing-Effekt aufgeteilt: STATUS_HOMING schaltet Logo und Caselight weiterhin gemeinsam; ein direkter Aufruf von sb_logo_homing betrifft jetzt nur das Logo.
- Statuswechsel setzen Caselight außerhalb Homing/Printing/Maintenance explizit auf aus (auch wenn nur die initiale Startfarbe aktiv war).
- REPLACE=1 verhindert überlappende Effekte und greift nur auf betroffene LEDs zu, kein globales STOP_LED_EFFECTS mehr. Die MMU-Konfiguration bleibt unangetastet.
- STATUS_MAINTENANCE nutzt die bereits verwendete helle warmweiße Caselight-Farbe und den RGBW-Weißkanal des Toolheads auf 100%. Die tatsächliche elektrische Belastbarkeit der Toolhead-LED-Versorgung muss geprüft werden; bei Bedarf in beiden maintenance-Effekten den letzten Wert von 1.0 z. B. auf 0.4 senken. Kein ungetestetes RGB-Vollweiß am Caselight.
- Die alte direkte SET_LED-Makrosammlung aus lights/ ist nicht in der aktiven Config eingebunden. Nicht übernehmen. Sie enthält u. a. gleichnamige LIGHT_ON/OFF und STATUS-Makros.
- Getestet: statische Struktur, Referenzen, LED-Indizes. Nicht auf der Druckerhardware getestet.

Plugin-Dokumentation: https://github.com/julianschill/klipper-led_effect/blob/master/docs/LED_Effect.md
