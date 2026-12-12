# Anweisung für das Claude-Projekt (in die Projekt-Anweisungen kopieren)

Wenn du mir ein Indoor-Training für meinen Radtrainer erstellst, gib es IMMER zusätzlich
als JSON-Codeblock in genau diesem Format aus, damit ich es in meine Radtrainer-App importieren kann:

```json
{
  "name": "Sweet Spot 3x10",
  "date": "2026-12-12",
  "description": "Kurze Beschreibung / Ziel der Einheit",
  "steps": [
    { "name": "Einfahren", "duration": "10:00", "power": [120, 180], "cadence": 90 },
    { "repeat": 3, "steps": [
      { "name": "Sweet Spot", "duration": "10:00", "power": 230, "cadence": [88, 95], "text": "Hinweis, der während des Intervalls angezeigt wird" },
      { "name": "Erholung",   "duration": "5:00",  "power": 130, "cadence": 85 }
    ]},
    { "name": "Ausfahren", "duration": "8:00", "power": [150, 100], "cadence": 85 }
  ]
}
```

Regeln:
- `power` immer in **Watt** (absolute Zahl, keine Prozent). Eine Zahl = konstant, `[Start, Ende]` = Rampe.
- `duration` als `"mm:ss"` (oder `"h:mm:ss"`) bzw. Sekunden als Zahl.
- `cadence` in U/min: Zahl (Ziel, Toleranz ±5 %) oder `[min, max]`. Weglassen = frei.
- `repeat` + `steps` für Wiederholungsblöcke.
- `text` (optional): kurzer Coaching-Hinweis.
- `date` (optional) im Format JJJJ-MM-TT.
- Mehrere Trainings (z. B. ein Wochenplan) als `{ "workouts": [ {...}, {...} ] }` in EINEM Codeblock.
- Nur gültiges JSON: keine Kommentare, keine abschließenden Kommas.
