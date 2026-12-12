# Radtrainer

Trainings-App im Browser (Google Chrome) für Smart-Trainer mit Bluetooth (FTMS):
Workouts von Claude importieren, im ERG-Modus fahren, Fahrt als FIT-Datei für Garmin Connect / Strava speichern,
optional Zwift Click (+/−) und ein Comic-Strava-Bild per Gemini („Nano Banana“).

## Starten
**Am einfachsten:** https://nevermannsland.github.io/Radtrainer/ in Google Chrome öffnen – keine Installation nötig.

Oder lokal aus dem Ordner:
- **Mac:** Doppelklick auf `Radtrainer starten.command` (beim ersten Mal Rechtsklick → Öffnen).
- **Windows:** Doppelklick auf `Radtrainer starten (Windows).bat` (Python von python.org empfohlen).

Die App öffnet sich unter http://localhost:8765 in Chrome.

## Workouts mit Claude
Inhalt von `CLAUDE_PROJEKT_ANWEISUNG.md` in die Anweisungen eines Claude-Projekts kopieren.
Ein Beispiel-Workout liegt in `Grundlage_80min.json`.
