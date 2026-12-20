import SwiftUI

struct LichtpfadStart: View {
    let sterne: Int
    let starten: () -> Void

    var body: some View {
        Button(action: starten) {
            HStack(spacing: 10) {
                Fini(schritt: 0, sprung: true).frame(width: 64, height: 66)
                VStack(alignment: .leading, spacing: 5) {
                    Text("Abenteuer ab 6").font(.rounded(15))
                    Text(GameID.lichtpfad.title).font(.rounded(23, .heavy))
                        .lineLimit(1).minimumScaleFactor(0.65)
                    StarsView(count: sterne, size: 14)
                }
                Spacer(minLength: 0)
                Image(systemName: "play.circle.fill").font(.system(size: 38))
            }
            .foregroundColor(.white).padding(14)
            .background {
                GeometryReader { geo in
                    Image("Spiel-lichtpfad").resizable().scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height)
                        .overlay(LinearGradient(colors: [Palette.ink.opacity(0.92), Palette.ink.opacity(0.72), .clear],
                                                startPoint: .leading, endPoint: .trailing))
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 24))
        }
        .buttonStyle(BouncyButtonStyle())
        .accessibilityLabel("Glühwürmchenpfad, Abenteuer ab sechs Jahren, \(sterne) von drei Sternen")
    }
}

/// Fini läuft mit wechselnden Hinterpfoten und legt beim Sprung die Ohren an.
private struct Fini: View {
    let schritt: Double
    let sprung: Bool

    var body: some View {
        Canvas { g, s in
            g.scaleBy(x: s.width / 80, y: s.height / 80)
            let fell = Color(red: 1, green: 0.94, blue: 0.81)
            let ohr = Color(red: 1, green: 0.66, blue: 0.64)
            func oval(_ x: Double, _ y: Double, _ b: Double, _ h: Double, _ farbe: Color, _ winkel: Double = 0) {
                var ebene = g
                ebene.translateBy(x: x, y: y)
                ebene.rotate(by: .degrees(winkel))
                ebene.fill(Path(ellipseIn: CGRect(x: -b/2, y: -h/2, width: b, height: h)), with: .color(farbe))
            }
            let lauf = sprung ? 1 : sin(schritt)
            oval(10, 52, 18, 18, .white)
            oval(34, 55, 46, 37, fell, -22)
            oval(25 - 10 * lauf, 71, 23, 12, fell, 16 * lauf)
            oval(42 + 11 * lauf, 69, 23, 12, .white, -20 * lauf)
            oval(24, 47, 33, 10, .teal, -20)
            oval(44, 49, 32, 12, .mint, 12)
            for x in [35.0, 49.0] {
                let neigung = sprung ? -62.0 : -20 + 9 * lauf
                let mitte = x + (sprung ? -13 : 0)
                oval(mitte, sprung ? 24 : 17, 14, 35, fell, neigung)
                oval(mitte, sprung ? 24 : 17, 7, 24, ohr, neigung)
            }
            oval(50, 34, 44, 35, fell)
            oval(63, 41, 22, 16, .white)
            oval(45, 40, 11, 6, ohr)
            oval(56, 32, 7, 9, Palette.ink)
            oval(57, 30, 2.5, 2.5, .white)
            oval(72, 38, 6, 5, Palette.ink)
        }
        .accessibilityHidden(true)
    }
}

struct LichtpfadSpiel: View {
    @State var lauf: Lichtpfad
    let nochmal: () -> Void
    let schliessen: () -> Void
    @EnvironmentObject private var fortschritt: ProgressStore
    @Environment(\.scenePhase) private var phase
    @Environment(\.accessibilityReduceMotion) private var ruhig
    @Environment(\.accessibilityVoiceOverEnabled) private var vorlesen
    @State private var pause = false
    @State private var zeit = Date()

    private var ansage: String {
        if let tor = lauf.tor {
            return lauf.hilfe ? "Zähle immer \(tor.schritt) weiter. " + tor.frage : tor.frage
        }
        return lauf.laeuft ? "Tippe zum Springen. Sammle die Glühwürmchen." : GameID.lichtpfad.intro
    }

    var body: some View {
        ZStack {
            Palette.ink.ignoresSafeArea()
            if lauf.fertig {
                FinishView(stars: fortschritt.stars(for: .lichtpfad), onAgain: nochmal, onHome: schliessen)
            } else {
                VStack(spacing: 8) {
                    GameTopBar(done: lauf.etappe, total: 3, showsSpeaker: true,
                               onClose: schliessen, onRepeat: { Speaker.shared.say(ansage) })
                    ZStack {
                        Button(action: bewegen) {
                            wald.contentShape(Rectangle())
                        }
                        .buttonStyle(.plain).accessibilityHidden(true)
                        .disabled(pause || lauf.tor != nil)
                        if let tor = lauf.tor {
                            gabelung(tor)
                        } else {
                            VStack {
                                HStack {
                                    Label("\(lauf.licht) / 9", systemImage: "sparkles")
                                        .font(.rounded(21)).padding(12)
                                        .background(Palette.ink.opacity(0.85), in: Capsule())
                                    Spacer()
                                    if lauf.laeuft {
                                        Button {
                                            pause.toggle()
                                            if pause { Speaker.shared.stop() }
                                        } label: {
                                            Image(systemName: pause ? "play.fill" : "pause.fill")
                                                .frame(width: 52, height: 52).background(Palette.ink, in: Circle())
                                        }.accessibilityLabel(pause ? "Weiterlaufen" : "Pause")
                                    }
                                }.padding()
                                Spacer()
                                if !lauf.laeuft || pause {
                                    Text(pause ? "Pause" : "Fini und die Glühwürmchen")
                                        .font(.rounded(24, .heavy)).multilineTextAlignment(.center)
                                        .padding(12).background(Palette.ink.opacity(0.85), in: RoundedRectangle(cornerRadius: 20))
                                        .padding(.horizontal)
                                }
                                Spacer().frame(height: 12)
                            }
                        }
                    }
                    .foregroundColor(.white).clipShape(RoundedRectangle(cornerRadius: 26))
                    if lauf.tor == nil {
                        BigButton(title: pause ? "Weiter" : lauf.laeuft ? "Springen" : "Loslaufen",
                                  systemImage: !pause && lauf.laeuft ? "arrow.up" : "play.fill",
                                  tint: Tint.blue.color, action: bewegen).padding(.vertical, 8)
                    }
                }
                .padding(.horizontal, 12)
            }
        }
        .onAppear { Speaker.shared.say(ansage) }
        .onDisappear { Speaker.shared.stop() }
        .onChange(of: phase) { neu in
            if neu != .active && lauf.laeuft && lauf.tor == nil { pause = true }
        }
        .task(id: lauf.laeuft && !pause && lauf.tor == nil && phase == .active) {
            guard lauf.laeuft && !pause && lauf.tor == nil && phase == .active else { return }
            zeit = Date()
            while !Task.isCancelled {
                do { try await Task.sleep(nanoseconds: 16_000_000) } catch { return }
                let jetzt = Date()
                let vorher = lauf.licht
                let ort = lauf.weg
                lauf.tick(jetzt.timeIntervalSince(zeit))
                zeit = jetzt
                if lauf.licht != vorher { MusicPlayer.shared.playCorrect() }
                if lauf.tor != nil { Speaker.shared.say(ansage); return }
                if lauf.weg == ort && lauf.flug == 0 {
                    if vorlesen { Speaker.shared.say("Baumstamm. Jetzt springen.") }
                    while lauf.flug == 0 && !Task.isCancelled {
                        do { try await Task.sleep(nanoseconds: 60_000_000) } catch { return }
                    }
                    zeit = Date()
                }
            }
        }
    }

    private func bewegen() {
        if pause { pause = false; return }
        lauf.tippen()
    }

    private func gabelung(_ tor: Lichtpfad.Tor) -> some View {
        VStack(spacing: 16) {
            Text(lauf.hilfe ? "Immer \(tor.schritt) weiter" : "Welche Zahl fehlt?")
                .font(.rounded(22))
            Text(tor.folge.map(String.init).joined(separator: "   ·   ") + "   ·   ?")
                .font(.rounded(34, .heavy)).lineLimit(1).minimumScaleFactor(0.65)
                .accessibilityLabel(tor.frage)
            HStack(spacing: 24) {
                ForEach(tor.auswahl, id: \.self) { zahl in
                    Button {
                        lauf.waehlen(zahl)
                        if lauf.fertig {
                            fortschritt.recordCompletion(of: .lichtpfad)
                            MusicPlayer.shared.playFinish()
                            Speaker.shared.say("Alle neun Glühwürmchen sind zu Hause. Danke für deine Hilfe.")
                        } else if lauf.hilfe {
                            Speaker.shared.say(ansage)
                        } else {
                            MusicPlayer.shared.playCorrect()
                            Speaker.shared.say("Genau, \(zahl).")
                        }
                    } label: {
                        Text("\(zahl)").font(.rounded(32, .heavy)).foregroundColor(Palette.ink)
                            .frame(width: 86, height: 72).background(.white, in: RoundedRectangle(cornerRadius: 20))
                    }
                }
            }
        }
        .padding(20).background(Palette.ink.opacity(0.96), in: RoundedRectangle(cornerRadius: 26))
        .padding(12)
    }

    private var wald: some View {
        GeometryReader { geo in
            let b = geo.size.width
            let h = geo.size.height
            let boden = h * 0.81
            let mass = min(1.65, b / 345, h / 340)
            let x = b * 0.21
            let sprung = CGFloat(lauf.hoehe) * mass
            let takt = ruhig ? 0 : lauf.weg / 11
            ZStack(alignment: .topLeading) {
                Image("Spiel-lichtpfad").resizable().scaledToFill()
                    .frame(width: b * 1.28, height: h)
                    .offset(x: ruhig ? -b * 0.14 : -b * 0.28 * CGFloat(lauf.weg) / 3240)
                Rectangle().fill(Palette.ink.opacity(0.72)).frame(width: b, height: h - boden).offset(y: boden)
                Capsule().fill(.mint).frame(width: b, height: 5).offset(y: boden)
                ForEach(0..<14, id: \.self) { i in
                    let pos: CGFloat = CGFloat(i) * b / 12 - (ruhig ? 0 : (CGFloat(lauf.weg) * mass).truncatingRemainder(dividingBy: b / 12))
                    Capsule().fill(.mint.opacity(0.4)).frame(width: 16, height: 5)
                        .position(x: pos, y: boden + (i.isMultiple(of: 2) ? 22 : 36))
                }
                ForEach(lauf.staemme.indices, id: \.self) { i in
                    let mitte = x + CGFloat(lauf.staemme[i] - lauf.weg) * mass
                    if mitte > -70 && mitte < b + 70 {
                        stamm(mass).position(x: mitte, y: boden - 16 * mass)
                        if i >= lauf.licht {
                            leuchten(mass).position(x: mitte, y: boden - 124 * mass)
                        }
                    }
                }
                Ellipse().fill(.black.opacity(0.32)).frame(width: 60 * mass, height: 10 * mass)
                    .position(x: x, y: boden + 4)
                Fini(schritt: takt, sprung: lauf.flug > 0)
                    .frame(width: 76 * mass, height: 76 * mass)
                    .position(x: x, y: boden - 37 * mass - sprung - CGFloat(abs(sin(takt))) * 4)
            }.frame(width: b, height: h, alignment: .topLeading).clipped()
        }
    }

    private func stamm(_ mass: CGFloat) -> some View {
        Capsule().fill(Color.brown.gradient)
            .overlay(alignment: .leading) {
                Circle().fill(.yellow.opacity(0.72)).padding(3)
                    .overlay(Circle().stroke(.brown, lineWidth: 2).padding(8))
            }
            .overlay(alignment: .topTrailing) {
                Image(systemName: "leaf.fill").foregroundColor(.mint).offset(y: -9)
            }
            .frame(width: 48 * mass, height: 34 * mass)
    }

    private func leuchten(_ mass: CGFloat) -> some View {
        ZStack {
            Circle().fill(.yellow.opacity(0.3)).frame(width: 56, height: 56)
            ForEach([-1, 1], id: \.self) { seite in
                Ellipse().fill(.white).frame(width: 12, height: 23)
                    .rotationEffect(.degrees(Double(seite * 38))).offset(x: CGFloat(seite * 10), y: -12)
            }
            Circle().fill(.yellow).frame(width: 24, height: 24).shadow(color: .yellow, radius: 9)
            HStack(spacing: 4) {
                Circle().frame(width: 4, height: 5)
                Circle().frame(width: 4, height: 5)
            }.foregroundColor(Palette.ink)
        }.scaleEffect(mass)
    }
}
