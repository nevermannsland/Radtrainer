# Anweisung für das Claude-Projekt (in die Projekt-Anweisungen kopieren)

Wenn du mir ein Indoor-Training für meinen Radtrainer erstellst, gib es IMMER zusätzlich
als JSON-Codeblock in genau diesem Format aus, damit ich es in meine Radtrainer-App importieren kann:

```json
{
  "name": "Schwelle 3x10",
  "date": "2026-12-12",
  "description": "Kurze Beschreibung / Ziel der Einheit",
  "steps": [
    { "name": "Einfahren", "duration": "10:00", "power": [120, 170], "cadence": 90, "hr": [95, 121] },
    { "repeat": 3, "steps": [
      { "name": "EB",         "duration": "10:00", "power": 195, "cadence": [88, 95], "hr": [129, 136], "text": "Hinweis, der während des Intervalls angezeigt wird" },
      { "name": "Erholung",   "duration": "5:00",  "power": 125, "cadence": 85, "hr": [95, 110] }
    ]},
    { "name": "Ausfahren", "duration": "8:00", "power": [150, 100], "cadence": 85, "hr": [95, 115] }
  ]
}
```

Regeln:
- `power` immer in **Watt** (absolute Zahl, keine Prozent). Eine Zahl = konstant, `[Start, Ende]` = Rampe.
- `duration` als `"mm:ss"` (oder `"h:mm:ss"`) bzw. Sekunden als Zahl.
- `cadence` in U/min: Zahl (Ziel, Toleranz ±5 %) oder `[min, max]`. Weglassen = frei.
- `hr` = Herzfrequenz-Vorgabe in **bpm** für jede Einheit: `[min, max]` (Zielbereich, bevorzugt) oder eine Zahl
  (Ziel, Toleranz ±5 bpm). Nimm den Pulsbereich, der zum Trainingsbereich des Intervalls gehört (Tabelle unten). Bei kurzen harten Intervallen (unter ca. 2 min) hinkt der Puls
  hinterher – dort `hr` weglassen. Weglassen = frei.
- `repeat` + `steps` für Wiederholungsblöcke.
- `text` (optional): kurzer Coaching-Hinweis.
- `date` (optional) im Format JJJJ-MM-TT.
- Mehrere Trainings (z. B. ein Wochenplan) als `{ "workouts": [ {...}, {...} ] }` in EINEM Codeblock.
- Nur gültiges JSON: keine Kommentare, keine abschließenden Kommas.
- Wähle `power` und `hr` eines Intervalls immer aus **demselben** Trainingsbereich.

## Meine Trainingsbereiche

| Bereich | Leistung | Herzfrequenz |
|---|---|---|
| KB (Kompensation/Regeneration) | unter 133 W | unter 104 bpm |
| GA1 (extensive Grundlage) | 133–172 W | 104–121 bpm |
| GA2 (intensive Grundlage) | 172–185 W | 122–128 bpm |
| EB (Entwicklungsbereich/Schwelle) | 185–203 W | 129–136 bpm |
| SB (Spitzenbereich) | über 203 W | über 136 bpm (Maximum im Test 177 bpm) |

Beispiel: Ein GA1-Intervall bekommt `"power": 155, "hr": [104, 121]`.
