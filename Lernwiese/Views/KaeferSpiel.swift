import SwiftUI

struct Glueckskaefer: View {
    var body: some View {
        Canvas { kontext, groesse in
            let mass = min(groesse.width, groesse.height) / 100
            kontext.scaleBy(x: mass, y: mass)
            func oval(_ x: CGFloat, _ y: CGFloat, _ b: CGFloat, _ h: CGFloat, _ farbe: Color) {
                kontext.fill(Path(ellipseIn: CGRect(x: x, y: y, width: b, height: h)), with: .color(farbe))
            }
            oval(10, 22, 80, 78, .black.opacity(0.13))
            oval(24, 1, 52, 45, Palette.ink)
            for x in [CGFloat(35), 55] {
                oval(x, 10, 10, 12, .white)
                oval(x + 2, 11, 6, 8, Palette.ink)
            }
            oval(8, 24, 84, 72, Palette.ink)
            for x in [CGFloat(9), 52] {
                oval(x, 24, 39, 68, Color(red: 0.92, green: 0.16, blue: 0.24))
                oval(x + 10, 36, 16, 16, Palette.ink)
                oval(x + 14, 63, 13, 13, Palette.ink)
                oval(x + 5, 50, 5, 11, .white.opacity(0.5))
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityHidden(true)
    }
}

struct KaeferSpiel: View {
    @State var spiel: Kaeferwiese
    let abschluss: () -> Void
    let nochmal: () -> Void
    let schliessen: () -> Void
    @Environment(\.accessibilityReduceMotion) private var ruhig
    @EnvironmentObject private var fortschritt: ProgressStore
    let kennung: GameID

    private var auftrag: String {
        if spiel.geloest {
            return "Prima! \(spiel.links) und \(spiel.rechts) sind zusammen \(spiel.aufgabe.gesamt)."
        }
        let zahl = spiel.aufgabe.ziel
        return "Links \(zahl == 1 ? "soll ein Käfer sitzen" : "sollen \(zahl) Käfer sitzen"). Tippe auf einen Pfeil."
    }

    var body: some View {
        ZStack {
            MeadowBackground(showsSun: false)
            if spiel.fertig {
                FinishView(stars: fortschritt.stars(for: kennung), onAgain: nochmal, onHome: schliessen)
            } else {
                VStack(spacing: 12) {
                    GameTopBar(done: spiel.nummer, total: spiel.aufgaben.count, showsSpeaker: true,
                               onClose: schliessen, onRepeat: { Speaker.shared.say(auftrag) })
                    ScrollView {
                        VStack(spacing: 20) {
                            MascotSays(text: auftrag, mood: spiel.geloest ? .happy : .waving, size: 78)
                            HStack(spacing: 10) {
                                blatt(spiel.links, seite: "Links")
                                blatt(spiel.rechts, seite: "Rechts")
                            }
                            if spiel.geloest {
                                Button {
                                    guard !spiel.fertig else { return }
                                    if spiel.weiter() { abschluss() }
                                    else { Speaker.shared.say(auftrag) }
                                } label: {
                                    Label("Weiter", systemImage: "checkmark.circle.fill")
                                        .font(.rounded(23)).padding().frame(maxWidth: .infinity)
                                        .background(Capsule().fill(Palette.ink)).foregroundColor(.white)
                                }
                            } else {
                                HStack(spacing: 14) {
                                    pfeil(links: true)
                                    pfeil(links: false)
                                }
                            }
                        }.padding(.bottom, 12)
                    }
                }.padding(.horizontal, 16).frame(maxWidth: 650)
            }
        }
        .onAppear { Speaker.shared.say(auftrag) }
    }

    private func blatt(_ anzahl: Int, seite: String) -> some View {
        VStack {
            Text("\(anzahl)").font(.rounded(34, .heavy)).foregroundColor(Palette.ink)
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 5), count: 3), spacing: 5) {
                ForEach(0..<anzahl, id: \.self) { i in
                    Glueckskaefer().frame(maxWidth: 41, maxHeight: 41).rotationEffect(.degrees(i.isMultiple(of: 2) ? -16 : 17))
                        .transition(.scale.combined(with: .opacity))
                }
            }.frame(height: 187, alignment: .center)
        }
        .padding(12)
        .frame(maxWidth: .infinity)
        .background(RoundedRectangle(cornerRadius: 40).fill(
            LinearGradient(colors: [.white, Color(red: 0.69, green: 0.9, blue: 0.49)],
                           startPoint: .top, endPoint: .bottom)))
        .overlay(RoundedRectangle(cornerRadius: 40).stroke(.white, lineWidth: 3))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(seite) sitzen \(anzahl) Käfer")
    }

    private func pfeil(links: Bool) -> some View {
        let leer = (links ? spiel.rechts : spiel.links) == 0
        return Button {
            withAnimation(ruhig ? nil : .easeInOut(duration: 0.22)) { spiel.bewege(nachLinks: links) }
            Speaker.shared.say(spiel.geloest ? auftrag : "Links: \(spiel.links)")
        } label: {
            Image(systemName: links ? "arrow.left" : "arrow.right")
                .font(.system(size: 30, weight: .heavy))
                .frame(maxWidth: .infinity, minHeight: 68)
                .foregroundColor(.white)
                .background(Capsule().fill(Palette.ink))
        }
        .accessibilityLabel(links ? "Einen Käfer nach links setzen" : "Einen Käfer nach rechts setzen")
        .disabled(leer).opacity(leer ? 0.4 : 1)
    }
}
