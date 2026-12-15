#!/usr/bin/env bash
# diagnose.sh: sammelt Systeminfos fuer die Fehlersuche

ausgabe="diagnose.txt"
zeitpunkt=$(date '+%Y-%m-%d %H:%M')

echo "=== Diagnose von $(hostname), $zeitpunkt ===" > "$ausgabe"

echo "--- Laufzeit seit Start ---" >> "$ausgabe"
uptime -p >> "$ausgabe"

echo "--- Speicherplatz ---" >> "$ausgabe"
df -h / >> "$ausgabe"

echo "--- Arbeitsspeicher ---" >> "$ausgabe"
free -h >> "$ausgabe"

echo "--- Fehler im Roboter-Log ---" >> "$ausgabe"
grep -c ERROR ../projekt2/roboter.log >> "$ausgabe"

echo "Fertig: $ausgabe geschrieben"

echo "--- Letzen 3 Zeilen im ROboter-Log ---" >> "$ausgabe"
tail -n 3 ../projekt2/roboter.log >> "$ausgabe"

echo "--- Warnungen im Roboter-Log ---" >> "$ausgabe"
grep -c WARN ../projekt2/roboter.log >> "$ausgabe"
