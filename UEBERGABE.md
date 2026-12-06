# Übergabe Lernwiese

**Stand: 05.12.2026** · Diese Datei ist der Einstieg für jede KI und jede Person, die an der App weiterarbeitet.
Sie wird bei jeder Änderung mitgepflegt. Ausführliche Beschreibung der App: `README.md`.
Vorschläge für die Weiterentwicklung: `VERBESSERUNGSPLAN.md`.

## 1. Worum es geht

Lernwiese ist eine iPhone-/iPad-App mit 15 ruhigen Lernspielen für Kinder von 4 bis 8 Jahren (Igel Pieks,
Welten Zahlen, Tiere, Natur, Knobeln). Alles wird auf Deutsch vorgelesen. Eigentümer ist Karim
(Bauingenieur, **kein Programmierer** – mit ihm auf Deutsch und ohne Fachsprache reden).

**Unverrückbare Regeln** (Kids-Kategorie, App Store Review Guidelines 1.3 und 5.1.4):

- kostenlos, keine Werbung, keine In-App-Käufe, kein Abo, keine Anmeldung
- keine Datenerfassung, kein Tracking, keine Analyse-Werkzeuge, **keine Netzwerkzugriffe**, keine Fremd-Bibliotheken
- kein Mikrofon, keine Kamera
- Links nach außen und Einstellungen nur hinter der Elternschranke
- ruhig: kein Zeitdruck, keine Strafen, Musik höchstens 80 Schläge/Minute
- Bildschirmzeit-Begrenzung bleibt eingeschaltet

**Arbeitsregeln**: auf eigenem Zweig arbeiten, nach jedem Schritt committen und pushen, Pull Request als
Entwurf. **Nicht nach `main` mergen und nichts im App Store einreichen ohne Karims OK.**

## 2. Aktueller Stand

### Fertig (alles auf `main`)

| Wann | Was |
| --- | --- |
| 31.10.2026 | Version 1.0 mit 10 Spielen, Vorlesen, Sterne/Stufen, Eltern-Bereich, Datenschutzseite (`docs/`) |
| 31.10.2026 | **Build 21 (10 Spiele) bei Apple zur Prüfung eingereicht** (Actions-Lauf „TestFlight & App Store“, `submit_for_review: true`, Meldung „Successfully submitted the app for review“) |
| 14.11.2026 | PR #1 „Lernwiese 2“ gemergt: 5 Knobel-Spiele (jetzt 15), eigene Musik, Bildschirmzeit, Igel Pieks |
| 15.11.2026 | **Build 31 (15 Spiele) zu TestFlight hochgeladen**, Store-Texte und 20 Screenshots für Version 1.0 aktualisiert – **nicht** eingereicht (`submit_for_review: false`) |
| 22.11.2026 | PR #2: Aufbewahrung der Actions-Dateien gekürzt |
| 06.12.2026 | PR #4 gemergt: Fehler F1–F4, F6, F8–F10 behoben (CI grün; F3/F4 noch auf echtem Gerät prüfen) |
| 06.12.2026 | PR #3 gemergt: diese Übergabe, `VERBESSERUNGSPLAN.md`, `skills/` |

### Zweig `lernwiese-2-musik-zeitlimit`

Vollständig in `main` enthalten (PR #1, gemergt am 14.11.2026). Er hat **keine** eigenen Änderungen mehr.
Karim hat das Löschen (mit Sicherungs-Tag) über die Übersichts-Sitzung freigegeben; die Rechteprüfung der
Cloud-Umgebung hat das Löschen ohne direkte Bestätigung von Karim in dieser Sitzung blockiert. Ebenso noch
vorhanden: `claude/uebergabe-verbesserungsplan`, `claude/fehlerbehebung-1` (beide vollständig in `main`).
Löschen erst, wenn Karim es direkt hier bestätigt; vorher Tag `sicherung/<zweig>` setzen.

### Unklar – muss Karim in App Store Connect nachsehen

**Stand 06.12.2026: Karim weiß es gerade nicht. Offen lassen, nicht darauf warten.**

- Ist Version 1.0 inzwischen **veröffentlicht**, noch **in Prüfung** oder **abgelehnt**? (Von hier aus nicht
  sichtbar: der öffentliche App-Store-Katalog ist aus der Cloud-Umgebung gesperrt.)
- Welcher Build ist bei 1.0 ausgewählt: 21 (10 Spiele) oder 31 (15 Spiele)? Die Store-Beschreibung spricht seit
  15.11. von **15 Spielen**. Dass am 15.11. Texte für „1.0“ noch hochgeladen werden konnten, spricht dafür, dass
  1.0 damals noch nicht live war (z. B. abgelehnt oder zurückgezogen).

### Arbeitszweig dieser Übergabe

PR #3 und PR #4 sind mit Karims OK (06.12.2026) in `main` gemergt.

**Aktueller Arbeitszweig: `claude/lernwiese-1-1`** (Entwurfs-PR, sammelt alles für Version 1.1):
- erledigt: Stummschalter (F5), Spielzeit-Pause im Eltern-Bereich/Pausen-Bildschirm (F7, mit Test),
  Versionsnummer im Release-Ablauf aus `project.yml`
- erledigt (Design, Teil 1): Pieks atmet ruhig und hüpft bei richtigen Antworten (`Mascot(hop:)`), Blinzeln
  ohne Zeitgeber-Leck, Vibration vorbereitet (`Haptics.prepare()`), „Bewegung reduzieren“ auch bei Knöpfen und
  Schluss-Bildschirm
- erledigt (Sprachen, Teil 1): `Models/AppLanguage.swift` – Stimme und Wochentage folgen der App-Sprache
- erledigt (Geschwindigkeit): Spielzeit-Zähler benachrichtigt die Ansichten nur noch einmal pro Minute statt
  jede Sekunde (mit Test); Stimmenliste wird zwischengespeichert
- als Nächstes: Design Teil 2 (Übergang Kachel → Spiel, Dynamic Type in Kinder-Ansichten, Abendmodus prüfen),
  dann Sprachen Teil 2 (siehe unten), dann Buchstaben-Welt

### Mehrsprachigkeit – Plan (Arabisch zuerst)

| Schritt | Was | Stand |
| --- | --- | --- |
| 1 | Zentrale App-Sprache, Stimme und Datumsformat sprachabhängig | erledigt (`AppLanguage`) |
| 2a | Bestandsliste aller Texte: `python3 scripts/collect_texts.py` erzeugt `i18n/texte_de.tsv` (Art UI/INHALT, Datei, Zeile, Deutsch) – Stand 06.12.: 684 Texte, davon 68 Oberfläche, 616 Spielinhalt | erledigt |
| 2b | Oberflächentexte in einen String-Katalog `Localizable.xcstrings`, Deutsch als Quelle. **Erst zusammen mit Schritt 3 ausliefern:** sobald der Katalog eine arabische Übersetzung enthält, meldet iOS die App als arabisch (`AppLanguage.current`), die Spielinhalte wären dann aber noch deutsch | offen |
| 3a | Inhalts-Schicht: `ContentPack` (Listen je Sprache: `GermanContent.swift`, `ArabicContent.swift`) und `GamePhrases` (Satzbau je Sprache: `GermanPhrases`, `ArabicPhrases` in `GamePhrases.swift`). `RoundFactory` entscheidet nur noch *was* gefragt wird. Deutsch 1:1 übernommen | erledigt |
| 3b | Arabische Inhalte für Zahlen, Tiere, Natur (9 Spiele): einfaches Hocharabisch mit levantinischen Wörtern (z. B. „بوظة“), Zahlwörter 3–10 mit richtigem Geschlecht, Dual („تفاحتان“), keine Schweine (Ente/Bär stattdessen), Kamel und Löwe bei den Tierbabys. Alle Inhalts- und Runden-Tests laufen zusätzlich auf Arabisch (`LernwieseTests/ArabicTests.swift`, Umschalter `AppLanguage.override`) | erledigt, **Muttersprachler-Prüfung offen** |
| 3c | Arabisch für Knobeln: `ThinkingPack` (Formen, Muster, Schatten, „Was passt nicht?“) und Satzbau in `GamePhrases`, auch für den Formen-Garten (`ShapeGameView`). Paare-Spiel-Inhalte (`foodPairs`) sind schon in 3b enthalten. Tests laufen auf Arabisch mit (`ArabicThinkingTests`) | erledigt, Muttersprachler-Prüfung offen |
| 3d | Noch deutsch: Lob-/Trost-Sätze (`Phrases` in `Speaker.swift`), Spielnamen und Einleitungen (`GameCatalog.swift`), Klang-Echo-Blumen und -Sätze, Paare-Spiel-Sätze, Pausen-Ideen (`ScreenTime.swift`), Schluss-Sätze („Super gemacht! …“) in den Spiel-Ansichten | offen |
| 4 | Rechts-nach-links: SwiftUI spiegelt `HStack` automatisch; prüfen müssen wir `.offset`/`.position`-Layouts (Wiese, Sterne), Pfeile bei „Was kommt danach?“ und „Muster legen“ (Leserichtung!) | offen |
| 5 | Arabisch: levantinisch, kindgerecht, einfache Wörter. **Achtung:** iOS hat keine levantinische Stimme, nur Hocharabisch (`ar-001`) – Texte zum Vorlesen daher eher einfaches Hocharabisch mit levantinischen Wörtern, wo es natürlich klingt. Übersetzung von einer Muttersprachlerin/einem Muttersprachler prüfen lassen | offen |
| 6 | App-Store-Texte und Screenshots auf Arabisch (`fastlane/metadata/ar-SA`) | offen |
| 7 | Englisch | danach |

## 3. Bekannte Fehler und offene Punkte

Aus einer Code-Durchsicht am 05.12.2026 (gelesen, nicht kompiliert; F1–F3 selbst nachgeprüft).
**F1–F4, F6 und F8–F10 sind behoben (PR #4, in `main`). F5 und F7 behoben auf `claude/lernwiese-1-1`.**

| # | Fehler | Stelle | Schwere |
| --- | --- | --- | --- |
| F1 | Lautstärke-Regler im Eltern-Bereich startet die Musik bei jeder Bewegung neu (`settingsChanged()` ruft immer `startMood()`) | `Views/ParentViews.swift:245`, `Services/MusicPlayer.swift:77` | mittel |
| F2 | 5-Minuten-Hinweis wird während eines Spiels **doppelt** gesprochen (`.timeNotice()` an Startseite und Spiel) | `Views/HomeView.swift:64` und `:208` | mittel |
| F3 | Klang-Echo spielt nach dem Schließen/„Nochmal“ weiter (nicht abgebrochene `Task {}`); ähnlich beim Paare-Spiel (Stern wird 1,6 s später auch nach Schließen vergeben) | `Views/EchoGameView.swift:169/188/196`, `Views/MemoryGameView.swift:122` | mittel |
| F4 | Musik bleibt nach Kopfhörer-/Bluetooth-Wechsel stumm (kein Umgang mit Audio-Konfigurationswechsel; Unterbrechungen nur teilweise behandelt) | `Services/MusicPlayer.swift` | mittel (vermutet) |
| F5 | Audio-Sitzung `.playback` + `.duckOthers`: Musik spielt trotz Stummschalter, andere Apps bleiben leiser. **Gelöst:** `.ambient` (Musik/Klänge folgen dem Stummschalter), Vorlesen mit eigener System-Sitzung (`usesApplicationAudioSession = false`). **Auf dem Gerät prüfen:** Vorlesen bei eingeschaltetem Stummschalter hörbar? Klang-Echo ist bei Stummschalter stumm (nur Blumen leuchten) | `Services/Speaker.swift` | behoben, Geräteprüfung offen |
| F6 | Vorlesen spricht gleichzeitig mit VoiceOver | `Services/Speaker.swift` | mittel (Barrierefreiheit) |
| F7 | Spielzeit zählte auch im Eltern-Bereich und auf dem Pausen-Bildschirm. **Gelöst** (`setPaused`, `tick`) | `Models/ScreenTime.swift` | behoben |
| F8 | Knopf „Nochmal vorlesen“ im Klang-Echo spielt die Töne (Beschriftung falsch) | `Views/EchoGameView.swift:52` | gering |
| F9 | „Eltern: mehr Zeit erlauben“ nur ~38 pt hoch (Apple-Minimum 44 pt) | `Views/RestViews.swift` | gering |
| F10 | Möglicher doppelter Stern bei schnellem Doppeltipp auf „Fertig“ (unsicher) | `Views/QuizGameView.swift:151` | gering |

Weitere Schwachstellen: Schriftgrößen fest (kein Dynamic Type in Kinder-Ansichten), „Bewegung reduzieren“ nicht
überall beachtet, Stimmenliste wird beim Start im Hauptfaden gelesen, Musik-Erzeugung beim Start rechenintensiv
(~100 s Audio, 15–20 MB), viele Ansichten werden jede Sekunde neu berechnet (Spielzeit-Zähler), Vibration ohne
`prepare()`. Kein Dunkelmodus (Farben fest eingetragen), iPhone nur Hochformat.

Organisatorisch:

- **Versionsnummer** steht fest auf „1.0“ in `project.yml` und `.github/workflows/release.yml` (`--app_version "1.0"`).
  Für jedes Update nach der Veröffentlichung muss sie erhöht werden.
- Keine Git-Tags/Releases; Builds sind nur über die Actions-Laufnummer zuzuordnen (Build = Laufnummer × 10 + Versuch).

## 4. Aufbau des Projekts

| Ordner/Datei | Inhalt |
| --- | --- |
| `Lernwiese/App/LernwieseApp.swift` | Einstieg: lädt Fortschritt/Einstellungen, Audio, Musik, Spielzeit-Zähler |
| `Lernwiese/Models/GameCatalog.swift` | Welten (`World`) und 15 Spiele (`GameID`): Titel, Emoji, Farbe, Art |
| `Lernwiese/Models/RoundFactory*.swift`, `Content.swift`, `ThinkingContent.swift` | Inhalte und Aufgaben (5 Runden je Spiel, Stufe 0–2 = Anzahl Sterne) |
| `Lernwiese/Models/MemoryDeck.swift`, `ShapeRound.swift` | Paare-Spiel, Formen-Garten |
| `Lernwiese/Models/ProgressStore.swift`, `AppSettings.swift` | Sterne und Einstellungen (nur lokal, `UserDefaults`) |
| `Lernwiese/Models/ScreenTime.swift` | Tageslimit, Zähler (30 Tage) |
| `Lernwiese/Models/ParentalGate.swift` | Rechenaufgabe für Erwachsene |
| `Lernwiese/Models/Songs.swift`, `Synth.swift`, `Services/MusicPlayer.swift` | Musik als Noten im Code, Klangerzeugung, Wiedergabe |
| `Lernwiese/Models/Voice.swift`, `Services/Speaker.swift` | Vorlesen (beste deutsche Systemstimme) |
| `Lernwiese/Views/` | Oberfläche: `HomeView` (Wiese + Spielrahmen), `QuizGameView`, `MemoryGameView`, `ShapeGameView`, `EchoGameView`, `ParentViews`, `RestViews`, `Mascot`, `Components` |
| `Lernwiese/Demo/DemoContent.swift` | Demo-Modus für Screenshots (`-demo YES -screen …`) |
| `LernwieseTests/` | ~55 Unit-Tests (Inhalte, Aufgaben aller Spiele über 200 Zufallswerte, Sterne, Schranke, Bildschirmzeit, Musik-Noten, Stimmenwahl). **Keine** Tests für Ansichten, keine UI-Tests |
| `project.yml` | XcodeGen-Beschreibung; das `.xcodeproj` wird erst beim Bauen erzeugt (nicht im Repo) |
| `.github/workflows/ci.yml` | „Build & Test“: bei Push auf `main` und bei jedem PR |
| `.github/workflows/release.yml` | „TestFlight & App Store“: nur manuell |
| `fastlane/` | Store-Texte (nur `de-DE`), Kategorie, Angaben für Apples Prüfer |
| `docs/` | Webseite (GitHub Pages): Hilfe, Impressum, Datenschutz |
| `scripts/` | App-Symbol zeichnen, Simulator wählen, Screenshots, Apple-Schlüssel einrichten |
| `skills/` | Anleitungen für KI-Assistenten (SwiftUI, Apple-Design), siehe `skills/README.md` – nicht Teil der App |

Technik: SwiftUI, iOS 16 als Mindestversion, Swift 5, keine Fremd-Bibliotheken, keine Bild-/Tondateien
(Grafiken = SwiftUI-Formen, SF Symbols, Emoji). Alle Texte stehen fest auf Deutsch im Code (keine
Übersetzungsdateien).

**Neues Quiz-Spiel**: Fall in `GameID` ergänzen (der Compiler verlangt dann alle Angaben), Aufgaben in
`RoundFactory.rounds` und Inhalte in `Content.swift`; Tests erfassen es automatisch. Spielnamen (`rawValue`)
nie umbenennen – Sterne und ausgeblendete Spiele hängen daran. Store-Text „fünfzehn Spiele“ anpassen.

## 5. Bauen und testen

- **Diese Cloud-Umgebung ist Linux ohne Xcode.** Hier kann man Code lesen und ändern, aber nicht kompilieren
  oder im Simulator starten.
- **Jeder Push auf einen Zweig mit offenem PR** startet „Build & Test“ in GitHub Actions (macOS 26):
  Release-Build für Gerät, Unit-Tests im Simulator, Screenshots iPhone/iPad (als Download am Lauf, 3 Tage).
  Ergebnis abfragen: `gh api repos/ing-bassam/Lernwiese-App/actions/runs?branch=<zweig>`.
- **Auf Karims Mac**: `brew install xcodegen && xcodegen generate`, dann `Lernwiese.xcodeproj` in Xcode öffnen.
  (Laut README wird bisher „ohne eigenen Mac mit Xcode“ gearbeitet – alles läuft über Actions. Auf einem
  Windows-PC lassen sich iOS-Apps nicht bauen.)
- **TestFlight/App Store**: GitHub › Actions › „TestFlight & App Store“ › Run workflow. Zwei Schalter:
  „Texte und Screenshots hochladen“ und „zur Prüfung einreichen“. **Nur mit Karims OK starten.**
  Benötigt die Secrets `ASC_KEY_ID`, `ASC_ISSUER_ID`, `ASC_KEY_P8` und die Variable `TEAM_ID` (sind eingerichtet;
  der Lauf am 15.11. war erfolgreich).

## 6. Karims Entscheidungen

| Datum | Entscheidung |
| --- | --- |
| bis 11/2026 | Kostenlos, ohne Werbung, ohne Käufe, ohne Datenerfassung, offline (siehe Regeln oben) |
| bis 11/2026 | App-Store-Kategorie Bildung, zweite Kategorie Spiele › Familie; Kids-Kategorie |
| bis 11/2026 | Eigene Musik statt fremder Audiodateien; Bildschirmzeit nach AWMF-Leitlinie |
| 05.12.2026 | Auftrag: Bestandsaufnahme, Übergabe, Verbesserungsplan, Skills laden; Grafiken mit Higgsfield erst nach Kostennennung |
| 06.12.2026 | PR #3 und #4 nach `main` mergen |
| 06.12.2026 | Selbstständig nach den Empfehlungen weiterarbeiten; nach jedem Schritt committen/pushen; nichts an App Store/TestFlight ohne ausdrückliches OK |
| 06.12.2026 | App-Store-Stand unbekannt: als offen vermerken, nicht darauf warten |
| 06.12.2026 | Alte Zweige löschen, wenn alles in `main` ist (sonst vorher Tag) |
| 06.12.2026 | Reihenfolge: zuerst Design-Feinschliff (Apple-Niveau, Animationen, Haptik), dann neue Spiele (Buchstaben-Welt) |
| 06.12.2026 | Nächste Sprache **Arabisch** (levantinisch, kindgerecht, rechts nach links), danach Englisch; Mehrsprachigkeit jetzt vorbereiten |
| 06.12.2026 | Stummschalter: Apple-Standard – Musik schweigt; Vorlesen und Spieltöne nach Apple-Empfehlung |
| 06.12.2026 | Higgsfield: nur die kostenlosen Bilder aus dem Probezeitraum (bis 08.12.2026, 15:30 UTC); keine bezahlten Credits ohne Karims OK |
| 05.12.2026 | Sitzungen in der Claude-Seitenleiste übersichtlich halten: Titel beginnt mit der Gruppe („App ·“, „BIB-Software ·“, „Website ·“, „Büro ·“, „IT ·“, „Claude ·“), dazu das gleichnamige Schlagwort (bei Apps: „Apps“). Neue Lernwiese-Sitzungen: „App · Lernwiese – …“ |

*Offene Grundsatzfragen an Karim (gestellt am 05.12.2026, Antworten hier eintragen):* siehe Abschnitt 8.

## 7. Nächste Schritte

1. Design-Feinschliff auf `claude/lernwiese-1-1` (Phase 1 im Verbesserungsplan).
2. Mehrsprachigkeit vorbereiten: Texte in String-Katalog/Inhalts-Schicht, Sprache der Stimme wählbar, Rechts-nach-links prüfen.
3. Arabisch (levantinisch) als erste Zusatzsprache, danach Englisch.
4. Neue Welt „Buchstaben“.
5. Vor dem nächsten Upload: Versionsnummer in `project.yml` festlegen (1.0 bleibt, solange unklar ist, ob 1.0 live ist; sonst 1.1). TestFlight nur mit Karims ausdrücklichem OK; dann F3, F4, F5 auf dem Gerät prüfen.

## 8. Offene Fragen an Karim

1. Status in App Store Connect (live / in Prüfung / abgelehnt? Build 21 oder 31?) – Karim weiß es derzeit nicht.
2. Zweige löschen: bitte direkt in dieser Sitzung bestätigen (siehe Abschnitt 2).

Alle anderen Fragen vom 05.12. sind beantwortet (Abschnitt 6).
