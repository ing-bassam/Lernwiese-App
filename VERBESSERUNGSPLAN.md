# Verbesserungsplan Lernwiese (Vorschlag, Stand 05.12.2026)

Vorschlag zur Abstimmung mit Karim. Nichts davon ist beschlossen; Entscheidungen werden in `UEBERGABE.md`
(Abschnitt „Karims Entscheidungen“) festgehalten. Grundregeln gelten immer: kostenlos, keine Werbung,
keine Käufe, keine Anmeldung, kein Tracking, keine Netzwerkzugriffe, ruhig und ohne Zeitdruck.

Aufwand: S = bis 1 Tag, M = 2–4 Tage, L = 1–2 Wochen (KI-Arbeit plus Prüfläufe in GitHub Actions).

## Phase 0 – Aufräumen und absichern (vor allem anderen)

| # | Punkt | Warum | Aufwand |
| --- | --- | --- | --- |
| 0.1 | Status in App Store Connect klären: Ist 1.0 live? Welcher Build ist ausgewählt (21 = 10 Spiele, 31 = 15 Spiele)? | Die Store-Texte beschreiben schon 15 Spiele, eingereicht wurde aber Build 21 mit 10 Spielen. Passt der Build nicht zur Beschreibung, lehnt Apple ab bzw. Eltern sind enttäuscht. | Karim, 10 Min. |
| 0.2 | Versionsnummer automatisch erhöhen (1.0 → 1.1), Release-Workflow mit Eingabefeld für die Version | `release.yml` und `project.yml` haben „1.0“ fest eingetragen; ein Update nach Veröffentlichung geht so nicht. | S |
| 0.3 | Gefundene Fehler aus der Code-Durchsicht beheben (Liste in `UEBERGABE.md`) | Stabilität | S–M |
| 0.4 | Alten Zweig `lernwiese-2-musik-zeitlimit` löschen (ist vollständig in `main`) | Ordnung | Karim-OK, 1 Min. |

## Phase 1 – Design auf Apple-Niveau (Human Interface Guidelines)

- **Einheitliches Gestaltungssystem**: feste Farben, Abstände, Eckenradien, Schriftgrößen an einer Stelle
  (heute verteilt über die Ansichten). Grundlage für alles Weitere. (M)
- **Igel Pieks lebendiger**: Blinzeln, Atmen, Freuen, Trösten, Winken als kleine, ruhige Animationen; reagiert
  auf richtige/falsche Antworten. Mit „Bewegung reduzieren“ nur Überblenden. (M)
- **Übergänge**: weiche Übergänge zwischen Wiese, Welt und Spiel (gemeinsame Kachel „wächst“ ins Spiel),
  federnde Antwortknöpfe, sanftes Sterne-Fliegen am Spielende. (M)
- **Haptik gezielt**: leichtes Antippen, deutliches „richtig“, sehr weiches „nochmal“; Ziehen im Formen-Garten
  mit Einrast-Gefühl. Immer abschaltbar (gibt es schon). (S)
- **Klang**: kurze, warme Rückmeldetöne passend zur vorhandenen Spieluhr-Musik. (S)
- **iPad**: größere Spielflächen, zwei Spalten im Eltern-Bereich; iPhone im Querformat prüfen. (M)
- **Dunkelmodus / Abendmodus**: gedämpfte Farben ab dem Abend („Gute-Nacht-Wiese“), passt zur Bildschirmzeit-Idee. (M)
- **Liquid Glass (iOS 26)**: nur für Eltern-Bereich und Bedienleisten, mit Rückfall für iOS 16–25. (S)
- Eigene Illustrationen statt Emoji (optional, siehe Grafiken unten): einheitlicher Look, kein Unterschied
  zwischen Geräten/iOS-Versionen bei Emoji. (L)

## Phase 2 – Neue Spiele (Vorschläge, je M)

| Welt | Spiel | Lernziel |
| --- | --- | --- |
| Buchstaben (neu) | Anlaut-Wiese: „Welches Bild fängt mit M an?“ (vorgelesen) | Phonologische Bewusstheit, Vorschule |
| Buchstaben | Silben klatschen: Bild antippen, so oft klatschen wie Silben | Silben |
| Buchstaben | Reimpaare: Maus – Haus | Reime |
| Zahlen | Würfelbilder / Finger-Zahlen blitzschnell erkennen (ohne Zeitdruck) | Mengen auf einen Blick |
| Zahlen | Zahlen nachspuren mit dem Finger | Schreibmotorik |
| Natur | Tag und Nacht / Wer ist nachts wach? | Naturwissen |
| Knobeln | Labyrinth für Pieks (Weg mit dem Finger) | Planen, Feinmotorik |
| Knobeln | Unterschiede finden (2 Bilder) | Genau hinsehen |
| Alltag (neu) | Gefühle erkennen (froh, traurig, wütend …) | Sozial-emotional |
| Alltag | Uhr: volle und halbe Stunde (ab 6) | Uhrzeit |

Neue Spiele passen in das vorhandene Schema (`GameID` in `GameCatalog.swift`, Aufgaben in `RoundFactory`);
Quiz-artige Spiele sind schnell, Zieh- und Malspiele brauchen eigene Ansichten.

## Phase 3 – Geschwindigkeit

- Musik-Erzeugung beim Start messen; falls spürbar, im Hintergrund vorbereiten oder zwischenspeichern. (S)
- Startzeit und Ruckler mit Instruments messen (auf Karims Mac oder per Skript in Actions). (S)
- App-Größe im Blick behalten (heute sehr klein, weil keine Bild-/Tondateien). (S)

## Phase 4 – Barrierefreiheit

- VoiceOver: jede Kachel, jedes Bild und jede Antwort mit sinnvoller Beschreibung; Prüfung im Simulator. (S–M)
- Große Schrift (Dynamic Type) im Eltern-Bereich vollständig, in Spielen begrenzt skalierend. (S)
- Mindestgröße 44 × 44 pt für alle Tippflächen (für Kinder eher 60+). (S)
- Farbe nie als einziges Unterscheidungsmerkmal (Farbenblindheit), ausreichend Kontrast. (S)
- Schalter-Steuerung und „Bewegung reduzieren“ in jedem Spiel testen. (S)
- Automatische Prüfung: UI-Tests mit Barrierefreiheits-Audit (`performAccessibilityAudit`, ab Xcode 15) in CI. (S)

## Phase 5 – Weitere Sprachen

Heute stehen alle Texte direkt im Code (nur Deutsch). Erster Schritt: Texte in einen String-Katalog
(`Localizable.xcstrings`) auslagern (M–L). Danach je Sprache (M): Englisch (größter Markt), Türkisch, Arabisch
(braucht Rechts-nach-links-Darstellung, eigene Stimme, kulturell passende Inhalte), Ukrainisch. Vorlese-Stimme
gibt es auf iPhones für alle diese Sprachen. Store-Texte und Screenshots je Sprache.

## Phase 6 – App-Store-Auftritt und Marketing (ohne Werbung in der App)

- **Screenshots mit Rahmen und Überschrift** („Rechnen mit Bildern“, „Ohne Werbung, für immer“) statt reiner
  Bildschirmfotos; automatisch im Actions-Lauf erzeugt. (M)
- **App-Vorschau-Video** (15–30 s) aus dem Simulator aufgenommen – kostenlos, echt, von Apple bevorzugt. (S–M)
- **Schlüsselwörter** überarbeiten (z. B. „vorschule“, „rechnen lernen“, „kinderspiele ohne werbung“). (S)
- **Neuerungen-Text** für jedes Update (Skill `app-store-changelog`). (S)
- **„Bewerten“-Bitte** nur im Eltern-Bereich (Kids-Regeln). (S)
- **Webseite** `docs/` ausbauen: Spiele zeigen, Presse-Seite mit Bildern, Hinweis „kein Tracking“. (S)
- **Reichweite ohne Geld**: Kita-/Grundschul-Eltern, Elternforen, Bewertungsportale für Kinder-Apps
  (z. B. Stiftung Lesen, „Datenbank Kinder-Apps“ des DJI, Klick-Tipps), Pressemitteilung an Familien-Magazine. (Karim)
- **Bewerbung beim Apple-Redaktionsteam** („Featuring Nominations“ in App Store Connect). (Karim, 15 Min.)

## Grafiken mit Higgsfield (nur nach Karims OK)

Aktueller Kontostand: **10 Credits** (Tarif „Ultra“). Kostenabfrage vom 05.12.2026:

| Was | Modell (Standard) | Kosten |
| --- | --- | --- |
| 1 Bild, z. B. Hintergrund für Screenshot oder Werbebild | gpt_image_2_6 | ca. 0,75 Credits |
| 10 Screenshot-Hintergründe + 4 Werbebilder (mit Fehlversuchen ca. 25 Bilder) | ebenso | ca. 19 Credits |
| Neuer, einheitlicher Illustrationsstil für ~80 Inhaltsbilder (Tiere, Obst …) mit Fehlversuchen | ebenso | ca. 75–90 Credits |
| 1 Video, 15 s, Hochformat (z. B. für Instagram/TikTok) | seedance_2_5 | ca. 105 Credits |

Mit 10 Credits reichen die Mittel für etwa 13 Bilder; für Illustrationen oder Videos müssten Credits
nachgekauft werden. Hinweis: KI-Bilder in der App selbst müssen frei von Rechten Dritter sein und zu Apples
Regeln passen; das App-Vorschau-Video im Store muss echte App-Aufnahmen zeigen (kein KI-Video). Kostenlose
Alternative für Screenshot-Rahmen: selbst gezeichnet per Skript (wie heute das App-Symbol).

## Empfohlene Reihenfolge

1. Phase 0 (Klarheit über den Store-Stand, Versionsnummer, Fehler)
2. Phase 1 Pieks-Animationen + Haptik + Übergänge, gleichzeitig Phase 4 Barrierefreiheit → **Version 1.1**
3. Phase 6 Screenshots/Video/Schlüsselwörter für 1.1
4. Phase 2: Welt „Buchstaben“ mit 3 Spielen → **Version 1.2**
5. Phase 5 Texte auslagern, dann Englisch → **Version 2.0**; Arabisch/Türkisch nach Karims Wahl
