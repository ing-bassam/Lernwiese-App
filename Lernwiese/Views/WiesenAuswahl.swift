import SwiftUI

struct WiesenAuswahl: View {
    let welten: [World]
    let aktiv: World
    let waehlen: (World) -> Void

    private func bild(_ welt: World) -> String {
        switch welt {
        case .numbers: return "123.rectangle.fill"
        case .animals: return "pawprint.fill"
        case .nature: return "leaf.fill"
        case .abenteuer: return "moon.stars.fill"
        case .thinking: return "puzzlepiece.fill"
        }
    }

    var body: some View {
        HStack(spacing: 8) {
            ForEach(welten) { welt in
                Button {
                    waehlen(welt)
                    Speaker.shared.say(welt.title)
                } label: {
                    VStack(spacing: 6) {
                        Image(systemName: bild(welt)).font(.system(size: 27, weight: .bold)).frame(height: 32)
                        Text(welt.title).font(.rounded(15)).lineLimit(1).minimumScaleFactor(0.78)
                    }
                    .frame(maxWidth: .infinity, minHeight: 76)
                    .foregroundColor(aktiv == welt ? .white : Palette.ink)
                    .background(RoundedRectangle(cornerRadius: 22).fill(aktiv == welt ? Palette.ink : Color.white.opacity(0.9)))
                }
                .buttonStyle(BouncyButtonStyle())
                .accessibilityLabel(welt.title)
                .accessibilityAddTraits(aktiv == welt ? .isSelected : [])
            }
        }
    }
}
