import SwiftUI

/// Verwendet nur die ohnehin gespeicherten Sterne, ohne ein Protokoll anzulegen.
struct Lernblick: View {
    @EnvironmentObject private var fortschritt: ProgressStore

    private func idee(_ welt: World) -> String {
        switch welt {
        case .numbers: return "Verteilt fünf Löffel auf zwei Teller. Wie viele liegen unter dem Tuch, wenn zwei sichtbar sind?"
        case .animals: return "Denkt euch ein Tier aus. Die anderen erraten es anhand von drei Hinweisen zu Futter, Aussehen und Zuhause."
        case .nature: return "Sammelt drei Blätter und sortiert sie erst nach Größe, dann nach Farbe."
        case .abenteuer: return "Hüpft zusammen in Zweierschritten und zählt dabei laut mit."
        case .thinking: return "Klatscht und stampft im Wechsel. Wer kann die Folge fortsetzen?"
        }
    }

    var body: some View {
        Section {
            ForEach(World.allCases) { welt in
                DisclosureGroup {
                    Text(idee(welt)).font(.body)
                } label: {
                    let gespielt = welt.games.filter { fortschritt.stars(for: $0) > 0 }.count
                    LabeledContent(welt.title, value: "\(gespielt) von \(welt.games.count)")
                }
            }
        } header: {
            Text("Entdeckte Spiele")
        } footer: {
            Text("Gezählt werden Spiele mit mindestens einem Stern auf diesem Gerät. Das ist keine Bewertung. Tippe auf ein Thema für eine Spielidee ohne Bildschirm.")
        }
    }
}
