# Anweisung für das Claude-Projekt (in die Projekt-Anweisungen kopieren)

Wenn du mir ein Indoor-Training für meinen Radtrainer erstellst, gib es IMMER zusätzlich
als JSON-Codeblock in genau diesem Format aus, damit ich es in meine Radtrainer-App importieren kann:

```json
{
  "name": "Sweet Spot 3x10",
  "date": "2026-12-12",
  "description": "Kurze Beschreibung / Ziel der Einheit",
  "steps": [
    { "name": "Einfahren", "duration": "10:00", "power": [120, 180], "cadence": 90, "hr": [100, 130] },
    { "repeat": 3, "steps": [
      { "name": "Sweet Spot", "duration": "10:00", "power": 230, "cadence": [88, 95], "hr": [150, 162], "text": "Hinweis, der während des Intervalls angezeigt wird" },
      { "name": "Erholung",   "duration": "5:00",  "power": 130, "cadence": 85, "hr": [110, 135] }
    ]},
    { "name": "Ausfahren", "duration": "8:00", "power": [150, 100], "cadence": 85, "hr": [100, 125] }
  ]
}
```

Regeln:
- `power` immer in **Watt** (absolute Zahl, keine Prozent). Eine Zahl = konstant, `[Start, Ende]` = Rampe.
- `duration` als `"mm:ss"` (oder `"h:mm:ss"`) bzw. Sekunden als Zahl.
- `cadence` in U/min: Zahl (Ziel, Toleranz ±5 %) oder `[min, max]`. Weglassen = frei.
- `hr` = Herzfrequenz-Vorgabe in **bpm** für jede Einheit: `[min, max]` (Zielbereich, bevorzugt) oder eine Zahl
  (Ziel, Toleranz ±5 bpm). Leite die Werte aus meiner maximalen Herzfrequenz bzw. Laktatschwelle und der
  Intensität des Intervalls ab (Pulszonen). Bei kurzen harten Intervallen (unter ca. 2 min) hinkt der Puls
  hinterher – dort `hr` weglassen. Weglassen = frei.
- `repeat` + `steps` für Wiederholungsblöcke.
- `text` (optional): kurzer Coaching-Hinweis.
- `date` (optional) im Format JJJJ-MM-TT.
- Mehrere Trainings (z. B. ein Wochenplan) als `{ "workouts": [ {...}, {...} ] }` in EINEM Codeblock.
- Nur gültiges JSON: keine Kommentare, keine abschließenden Kommas.
