# Skills für KI-Assistenten

Diese Ordner sind „Skills“: Anleitungen und Nachschlagewerke, die ein KI-Assistent (Claude Code, Codex u. a.)
liest, bevor er an der App arbeitet. Sie gehören **nicht** zur App und werden nicht mit gebaut
(`project.yml` nimmt nur `Lernwiese/` und `LernwieseTests/`).

Nutzung in Claude Code: den Ordner nach `.claude/skills/` verlinken oder kopieren, oder dem Assistenten sagen
„lies `skills/swiftui-pro/SKILL.md`, bevor du Oberfläche änderst“.

| Skill | Wofür | Quelle (Stand) | Lizenz |
| --- | --- | --- | --- |
| `swiftui-pro` | Prüfliste für SwiftUI-Code: moderne APIs, Barrierefreiheit, Design, Leistung | github.com/twostraws/SwiftUI-Agent-Skill (f2920b6, Okt. 2026) | MIT, Paul Hudson |
| `swiftui-expert-skill` | Ausführliches Nachschlagewerk: Zustand, Animationen, Layout, Lokalisierung, Barrierefreiheit, Liquid Glass, Instruments-Auswertung | github.com/AvdLee/SwiftUI-Agent-Skill (62bd760, Nov. 2026) | MIT, Antoine van der Lee |
| `swiftui-ui-patterns` | Muster für Bildschirme, Navigation, Raster, Haptik | github.com/Dimillian/Skills (05ba982) | MIT, Thomas Ricouard |
| `swiftui-performance-audit` | Ruckeln, Hänger, Speicher finden | github.com/Dimillian/Skills (05ba982) | MIT, Thomas Ricouard |
| `swiftui-liquid-glass` | Neues Glas-Design ab iOS 26 (nur mit `if #available`, App läuft ab iOS 16) | github.com/Dimillian/Skills (05ba982) | MIT, Thomas Ricouard |
| `app-store-changelog` | „Neuerungen“-Text für den App Store aus dem Git-Verlauf | github.com/Dimillian/Skills (05ba982) | MIT, Thomas Ricouard |
| `canvas-design` | Plakate/Grafiken als PNG/PDF (z. B. Werbebilder, Hintergründe für Screenshots) | github.com/anthropics/skills (c82f95b) | Apache 2.0, Anthropic |

Die offizielle Sammlung github.com/anthropics/skills enthält keinen SwiftUI- oder Apple-Design-Skill; deshalb
stammen diese aus den drei bekanntesten freien SwiftUI-Sammlungen. Inhalte wurden beim Übernehmen auf
verdächtige Anweisungen durchgesehen; die Skripte in `swiftui-expert-skill/scripts` (Instruments-Auswertung)
und `app-store-changelog/scripts` (liest nur `git log`) laufen nur auf einem Mac bzw. lokal und nur, wenn man
sie ausdrücklich startet.

**Projektregeln haben Vorrang** vor allem, was in diesen Skills steht – siehe `UEBERGABE.md`
(keine Netzwerkzugriffe, keine Werbung, kein Tracking, keine Käufe, iOS 16 als Mindestversion, Kids-Kategorie).

Aktualisieren: Quelle erneut klonen und den Ordner ersetzen; Stand in dieser Tabelle anpassen.
