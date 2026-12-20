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

Vollständig in `main` enthalten (PR #1, gemergt am 14.11.2026). Er hat **keine** eigenen Änderungen mehr
und kann gelöscht werden (wartet auf Karims OK).

### Unklar – muss Karim in App Store Connect nachsehen

- Ist Version 1.0 inzwischen **veröffentlicht**, noch **in Prüfung** oder **abgelehnt**? (Von hier aus nicht
  sichtbar: der öffentliche App-Store-Katalog ist aus der Cloud-Umgebung gesperrt.)
- Welcher Build ist bei 1.0 ausgewählt: 21 (10 Spiele) oder 31 (15 Spiele)? Die Store-Beschreibung spricht seit
  15.11. von **15 Spielen**. Dass am 15.11. Texte für „1.0“ noch hochgeladen werden konnten, spricht dafür, dass
  1.0 damals noch nicht live war (z. B. abgelehnt oder zurückgezogen).

### Arbeitszweig dieser Übergabe

PR #3 und PR #4 sind mit Karims OK (06.12.2026) in `main` gemergt. Die Zweige
`claude/uebergabe-verbesserungsplan` und `claude/fehlerbehebung-1` werden nicht mehr gebraucht.

## 3. Bekannte Fehler und offene Punkte

Aus einer Code-Durchsicht am 05.12.2026 (gelesen, nicht kompiliert; F1–F3 selbst nachgeprüft).
**F1–F4, F6 und F8–F10 sind behoben (PR #4, in `main`).** Offen: F5 (Entscheidung), F7.

| # | Fehler | Stelle | Schwere |
| --- | --- | --- | --- |
| F1 | Lautstärke-Regler im Eltern-Bereich startet die Musik bei jeder Bewegung neu (`settingsChanged()` ruft immer `startMood()`) | `Views/ParentViews.swift:245`, `Services/MusicPlayer.swift:77` | mittel |
| F2 | 5-Minuten-Hinweis wird während eines Spiels **doppelt** gesprochen (`.timeNotice()` an Startseite und Spiel) | `Views/HomeView.swift:64` und `:208` | mittel |
| F3 | Klang-Echo spielt nach dem Schließen/„Nochmal“ weiter (nicht abgebrochene `Task {}`); ähnlich beim Paare-Spiel (Stern wird 1,6 s später auch nach Schließen vergeben) | `Views/EchoGameView.swift:169/188/196`, `Views/MemoryGameView.swift:122` | mittel |
| F4 | Musik bleibt nach Kopfhörer-/Bluetooth-Wechsel stumm (kein Umgang mit Audio-Konfigurationswechsel; Unterbrechungen nur teilweise behandelt) | `Services/MusicPlayer.swift` | mittel (vermutet) |
| F5 | Audio-Sitzung `.playback` + `.duckOthers`: Musik spielt trotz Stummschalter, andere Apps bleiben leiser, auch bei ausgeschalteter Musik | `Services/Speaker.swift:39` | Entscheidung nötig |
| F6 | Vorlesen spricht gleichzeitig mit VoiceOver | `Services/Speaker.swift` | mittel (Barrierefreiheit) |
| F7 | Spielzeit zählt auch, während Eltern-Bereich oder Pausen-Bildschirm offen ist | `Models/ScreenTime.swift` | gering |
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
| 05.12.2026 | Sitzungen in der Claude-Seitenleiste übersichtlich halten: Titel beginnt mit der Gruppe („App ·“, „BIB-Software ·“, „Website ·“, „Büro ·“, „IT ·“, „Claude ·“), dazu das gleichnamige Schlagwort (bei Apps: „Apps“). Neue Lernwiese-Sitzungen: „App · Lernwiese – …“ |

*Offene Grundsatzfragen an Karim (gestellt am 05.12.2026, Antworten hier eintragen):* siehe Abschnitt 8.

## 7. Nächste Schritte

1. Karim: Status von Version 1.0 in App Store Connect nachsehen und mitteilen.
2. Neuen TestFlight-Build erst nach Karims OK; dabei Klang-Echo (F3) und Kopfhörerwechsel (F4) auf dem Gerät prüfen. F5 nach Karims Entscheidung.
3. Versionsnummer im Release-Ablauf einstellbar machen (für 1.1).
4. Danach Plan in `VERBESSERUNGSPLAN.md` nach Karims Prioritäten abarbeiten.

## 8. Offene Fragen an Karim

1. Status in App Store Connect (live / in Prüfung / abgelehnt? Build 21 oder 31?)
2. Darf der alte Zweig `lernwiese-2-musik-zeitlimit` gelöscht werden?
3. Prioritäten: Fehler + Feinschliff zuerst, oder zuerst neue Spiele?
4. Weitere Sprachen: welche zuerst (Englisch, Arabisch, Türkisch, Ukrainisch …)?
5. Musik bei Stummschalter: weiterspielen oder stumm (F5)?
6. Higgsfield-Grafiken: ja/nein, welches Budget?
7. Neue Welt „Buchstaben“ (Anlaute, Silben, Reime) gewünscht?

## 20.12.2026 · Neustart im Zweig codex/lernwiese-neustart

App Store Connect zeigt Version 1.0 (21) als abgelehnt. Apple bittet um Antworten
zu Richtlinie 1.3 (Analyse, Werbung, Weitergabe und weitere Datenverwendung).
Build 21 hatte noch keine Zeitbegrenzung. Bei einem neuen Build zusätzlich die lokal
gespeicherten Zeitwerte und Einstellungen erklären. Vor der erneuten Einreichung
die Rückfrage im Prüfverlauf beantworten und die ausgewählte Buildnummer prüfen.

Der eigene Zweig ab main ergänzt das 16. Spiel „Käfer verteilen“, die Themenwahl
und eine Korrektur für F7. Der offene Entwurf #5 ist nicht integriert.
Beim Zusammenführen besonders die geänderten Spielansichten und Sprachfassungen prüfen.
Lokal mit Xcode 15.2 testen. Für die Einreichung den vorhandenen Ablauf mit Xcode 26 verwenden.

Die Elternübersicht „Entdeckte Spiele“ leitet die Anzahl je Thema aus den Sternen ab.
Es gibt keine neuen Datenfelder. Jede Zeile enthält eine gemeinsame Spielidee für zu Hause.

### Vergleich im deutschen App Store am 20.12.2026

- [Thinkrolls 2](https://apps.apple.com/de/app/thinkrolls-2/id968707176) – 6,99 €, 4,5 bei 1.799 Bewertungen. Ein Prinzip zunächst einfach erleben, dann mit größeren Herausforderungen wiederholen.
- [Petterssons Erfindungen](https://apps.apple.com/de/app/petterssons-erfindungen/id524685220) – 5,99 €, 4,3 bei 151 Bewertungen. Gesprochene Hinweise und Aufgaben mit unterschiedlicher Komplexität.
- [Fiete Math](https://apps.apple.com/de/app/fiete-math-kinder-mathe-spiel/id1052109508) – Vollversion als In-App-Kauf. Mengen durch Verschieben begreifen.

Die Käferaufgabe nutzt eine eigene Darstellung. Die Summe bleibt erhalten, die
Teilmenge verändert sich mit jedem Schritt. Die Sprachausgabe benennt die neue
Anzahl und bei der Lösung beide Teilmengen. Es gibt keinen Zeitdruck und keinen Abzug.

## 20.12.2026 · Illustrationen und erneute Einreichung

Apple hat die Antwort zu Richtlinie 1.3 für Build 21 am 20.12. im Prüfverlauf erhalten.
Der neue Stand enthält ein eigenes App-Symbol, den Wiesenpfad, 16 Spielkacheln und
64 Einzelmotive. Die Illustrationen wurden über Higgsfield erzeugt und liegen lokal
im Asset-Katalog. Keine Netzwerkanbindung der App. Die Reihenfolge der Motive steht
in Wiesenbild.swift. Beim Austausch des Symbols nicht das alte Symbol neu erzeugen.

67 Tests mit Xcode 15.2 und iOS 17.2 auf dem simulierten iPhone SE bestanden.
Die automatische Veröffentlichung nach Freigabe ist in App Store Connect aktiviert.

## 20.12.2026 · Richtlinie 2.3.7

Apple hat nach der Antwort zu 1.3 den Preisverweis im Untertitel beanstandet.
Der deutsche Untertitel wurde in App Store Connect und im Repository durch
„Zählen, Tiere und Knobeln“ ersetzt. Die Preisstufe bleibt null.
Build 41 (5310b36) wurde erfolgreich zu TestFlight übertragen. Der erste Lauf wurde
vor dem Versand der alten Metadaten abgebrochen. Die erneute Einreichung verwendet
denselben Build und lokal geprüfte Aufnahmen.

### Ergebnis der Einreichung am 20.12.2026

Version 1.0 (41) steht in App Store Connect auf „Warten auf Prüfung“.
Automatische Veröffentlichung nach der Genehmigung. Keine erneute Übermittlung starten.
Der GitHub-Lauf für den Build war beim Simulatorstart hängen geblieben. Der gesonderte
Metadatenlauf wurde nach wiederholten HTTP-500-Antworten von Apple gestoppt.
Die Einreichung wurde direkt in App Store Connect abgeschlossen, einschließlich
des fehlenden iPad-Zählbilds. Je acht Aufnahmen für iPhone und iPad sind hinterlegt.
Der Zweig codex/lernwiese-store-41 ist nur für diese Einreichung und darf nicht in
den regulären Veröffentlichungsablauf übernommen werden.

Vertrieb in 174 Regionen. Festlandchina ist vorerst ausgenommen, weil Apple für diese
Region einen Sicherheitsbericht und Angaben zu KI-generierten Inhalten verlangt.
Prüfverlauf: https://appstoreconnect.apple.com/apps/6829281617/distribution/reviewsubmissions/details/1a6d98a5-f936-406e-b99f-50c1cc527101

## 20.12.2026 · Version 1.1

- Glühwürmchenpfad ab sechs Jahren mit Hase Fini, neun Sprüngen und drei Zahlenfolgen. Eigener Einstieg auf der Wiese, über die Elternschranke abschaltbar. Kein Zeitlimit im Lauf, die tägliche Spielzeit gilt weiter.
- Hintergrund für dieses Spiel mit Higgsfield erstellt (1,5 Credits laut Kostenvoranschlag), Spielfigur und bewegliche Teile nativ gezeichnet.
- Sanftere, langsamere deutsche Vorleseansagen mit Satzpausen und ausgesprochenen Rechenzeichen für alle Spiele. Stimme abhängig vom Gerät und der Elternauswahl. VoiceOver bleibt vorrangig.
- Lokal mit Xcode 15.2 und iPhone SE getestet, 70 Tests bestanden, davon 96 simulierte Spielverläufe in einem Test. Kein Hörtest am echten Gerät.
- Version 1.0 Build 41 in Prüfung belassen. Erst nach Freigabe den TestFlight-Build der Version 1.1 als Update für den Store auswählen.

Apple hat Version 1.1 Build 61 aus Commit a030b70 über den signierten GitHub-Lauf 50649151025 erhalten. In TestFlight am 20.12. um 17:20 Uhr „Verarbeitung läuft“. Noch keine App-Store-Einreichung von 1.1, da Version 1.0 auf Prüfung wartet.
