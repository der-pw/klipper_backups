#!/bin/bash

# Dateien umbenennen
mv /home/pi/printer_data/config/ext_configs/adxl.cfg /home/pi/printer_data/config/ext_configs/adxl.cfg_old

# Klipper neu starten
sudo systemctl restart klipper
