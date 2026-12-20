import SwiftUI

/// The meadow, with the break screen on top once the daily time is used up.
struct RootView: View {
    @EnvironmentObject private var settings: AppSettings
    @ObservedObject private var playTime = PlayTimeStore.shared

    private var resting: Bool {
        DemoContent.launchScreen == "rest" || playTime.status(settings: settings) == .over
    }

    var body: some View {
        ZStack {
            HomeView(resting: resting)
            if resting {
                RestView()
                    .transition(.opacity)
                    .zIndex(1)
            }
        }
        .animation(.easeInOut(duration: 0.6), value: resting)
        .onChange(of: resting) { isResting in
            if !isResting {
                MusicPlayer.shared.setMood(.meadow)
            }
        }
    }
}

struct HomeView: View {
    let resting: Bool
    @EnvironmentObject private var progress: ProgressStore
    @EnvironmentObject private var settings: AppSettings
    @State private var auswahl: World?
    @State private var activeGame: GameID?
    @State private var showingParents = false

    var body: some View {
        ZStack {
            MeadowBackground()
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    header
                    let welten = World.allCases.filter { $0 != .abenteuer && !visibleGames($0).isEmpty }
                    if settings.isVisible(.lichtpfad) {
                        LichtpfadStart(sterne: progress.stars(for: .lichtpfad)) { activeGame = .lichtpfad }
                    }
                    if let welt = auswahl.flatMap({ welten.contains($0) ? $0 : nil }) ?? welten.first {
                        WiesenAuswahl(welten: welten, aktiv: welt) { auswahl = $0 }
                        worldSection(welt)
                    } else if !settings.isVisible(.lichtpfad) {
                        Text("Im Elternbereich könnt ihr Spiele einschalten.")
                            .font(.rounded(22)).foregroundColor(Palette.ink).padding()
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .padding(.bottom, 48)
                .frame(maxWidth: 960)
                .frame(maxWidth: .infinity)
            }
        }
        .fullScreenCover(item: $activeGame) { game in
            GameContainer(game: game) { activeGame = nil }
                .environmentObject(progress)
                .environmentObject(settings)
        }
        .sheet(isPresented: $showingParents) {
            ParentFlowView()
                .environmentObject(progress)
                .environmentObject(settings)
        }
        .timeNotice()
        .onChange(of: showingParents) { offen in
            PlayTimeStore.shared.elternbereichOffen = offen
        }
        .onChange(of: resting) { isResting in
            guard isResting else { return }
            activeGame = nil
            showingParents = false
        }
        .onChange(of: activeGame) { game in
            if game == nil && !resting {
                MusicPlayer.shared.setMood(.meadow)
            }
        }
        .onAppear {
            if !resting {
                MusicPlayer.shared.setMood(.meadow)
            }
            if let game = DemoContent.launchGame {
                activeGame = game
            } else if DemoContent.launchScreen == "parents" {
                showingParents = true
            }
        }
    }

    private var header: some View {
        HStack(alignment: .center, spacing: 12) {
            Image("Pieks").resizable().scaledToFill()
                .frame(width: 76, height: 76).clipShape(Circle())
                .overlay(Circle().stroke(.white, lineWidth: 3))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 6) {
                Text("Lernwiese")
                    .font(.rounded(38, .heavy))
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                    .foregroundColor(Palette.ink)
                    .accessibilityAddTraits(.isHeader)
                HStack(spacing: 6) {
                    Image(systemName: "star.fill").foregroundColor(Palette.star)
                    Text("\(progress.total)")
                        .foregroundColor(Palette.ink)
                }
                .font(.rounded(22, .heavy))
                .padding(.horizontal, 14)
                .padding(.vertical, 6)
                .background(Capsule().fill(Color.white.opacity(0.9)))
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("\(progress.total) Sterne gesammelt")
            }
            Spacer()
            Button {
                showingParents = true
            } label: {
                VStack(spacing: 2) {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 20, weight: .bold))
                    Text("Eltern")
                        .font(.rounded(13, .bold))
                }
                .foregroundColor(Palette.ink)
                .frame(width: 66, height: 66)
                .background(Circle().fill(Color.white).shadow(color: .black.opacity(0.12), radius: 4, y: 2))
            }
            .buttonStyle(BouncyButtonStyle())
            .accessibilityLabel("Eltern-Bereich")
        }
    }

    private func visibleGames(_ world: World) -> [GameID] {
        world.games.filter(settings.isVisible)
    }

    private func worldSection(_ world: World) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 135, maximum: 260), spacing: 14)], spacing: 16) {
                ForEach(visibleGames(world)) { game in
                    GameTile(game: game, stars: progress.stars(for: game)) {
                        activeGame = game
                    }
                }
            }
        }
    }
}

struct GameTile: View {
    let game: GameID
    let stars: Int
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 0) {
                Color.clear.aspectRatio(1.62, contentMode: .fit)
                    .overlay {
                        Image("Spiel-" + game.rawValue)
                            .resizable().scaledToFill()
                    }
                    .clipped()
                Text(game.title)
                    .font(.rounded(18, .heavy))
                    .foregroundColor(Palette.ink)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.78)
                    .frame(minHeight: 46)
                    .padding(.horizontal, 6)
                StarsView(count: stars, size: 16).padding(.bottom, 10)
            }
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).strokeBorder(.white, lineWidth: 3))
            .shadow(color: Palette.ink.opacity(0.16), radius: 5, y: 4)
        }
        .buttonStyle(BouncyButtonStyle())
        .accessibilityLabel("\(game.title), \(stars) von \(ProgressStore.maxStars) Sternen")
    }
}

/// Starts a game with the difficulty that matches the stars collected so far.
struct GameContainer: View {
    let game: GameID
    let onClose: () -> Void
    @EnvironmentObject private var progress: ProgressStore
    @State private var session = 0

    var body: some View {
        Group {
            switch game.kind {
            case .lichtpfad:
                LichtpfadSpiel(lauf: Lichtpfad(stufe: level, saat: seed), nochmal: again, schliessen: close)
            case .kaefer:
                KaeferSpiel(spiel: Kaeferwiese(stufe: level, saat: seed),
                            abschluss: { progress.recordCompletion(of: game) },
                            nochmal: again, schliessen: close, kennung: game)
            case .memory:
                MemoryGameView(game: game, level: level, seed: seed, speaksIntro: session == 0,
                               onAgain: again, onClose: close)
            case .shapes:
                ShapeGameView(game: game, level: level, seed: seed, speaksIntro: session == 0,
                              onAgain: again, onClose: close)
            case .echo:
                EchoGameView(game: game, level: level, seed: seed, speaksIntro: session == 0,
                             onAgain: again, onClose: close)
            case .quiz:
                QuizGameView(game: game, level: level, seed: seed, speaksIntro: session == 0,
                             onAgain: again, onClose: close)
            }
        }
        .id(session)
        .timeNotice()
        .onAppear {
            // The tone game is about listening, so the background music stays quiet there.
            MusicPlayer.shared.setMood(game.kind == .echo ? .silent : .play)
        }
    }

    private var level: Int {
        DemoContent.isActive ? DemoContent.level : progress.level(for: game)
    }

    private var seed: UInt64 {
        DemoContent.isActive ? DemoContent.seed : UInt64.random(in: 1...UInt64.max)
    }

    private func again() {
        session += 1
    }

    private func close() {
        Speaker.shared.stop()
        onClose()
    }
}
