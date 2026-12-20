import Foundation

/// Entfernungen in Spielpunkten. Ein Sprung überbrückt 160 Punkte.
struct Lichtpfad {
    struct Tor {
        let start: Int
        let schritt: Int
        let auswahl: [Int]
        var ziel: Int { start + 3 * schritt }
        var folge: [Int] { (0...2).map { start + $0 * schritt } }
        var frage: String { folge.map(String.init).joined(separator: ", ") + ". Welche Zahl kommt jetzt?" }
    }

    let tore: [Tor]
    let staemme: [Double]
    let tempo: Double
    private(set) var weg = 0.0
    private(set) var flug = 0.0
    private(set) var licht = 0
    private(set) var etappe = 0
    private(set) var laeuft = false
    private(set) var hilfe = false
    var fertig: Bool { etappe == tore.count }
    var naechster: Double? { licht < staemme.count ? staemme[licht] : nil }
    var tor: Tor? { !fertig && weg >= Double(etappe + 1) * 1080 ? tore[etappe] : nil }
    var hoehe: Double { 104 * flug * (2 - flug) }

    init(stufe: Int, saat: UInt64) {
        var zufall = SeededGenerator(seed: saat)
        let niveau = min(2, max(0, stufe))
        tempo = Double(142 + niveau * 18)
        var fragen: [Tor] = []
        var holz: [Double] = []
        for i in 0..<3 {
            let schritt = [[1, 1, 1], [1, 2, 2], [2, 3, 5]][niveau][i]
            let start = Int.random(in: 1...4, using: &zufall) * schritt
            let ziel = start + schritt * 3
            fragen.append(Tor(start: start, schritt: schritt,
                              auswahl: [ziel, ziel + [-1, 1].randomElement(using: &zufall)!].shuffled(using: &zufall)))
            for j in 0..<3 {
                holz.append(Double(i * 1080 + 196 + j * 316 + Int.random(in: -24...24, using: &zufall)))
            }
        }
        tore = fragen
        staemme = holz
    }

    mutating func tippen() {
        guard !fertig, tor == nil, flug == 0 else { return }
        if laeuft { flug = 0.001 }
        laeuft = true
    }

    mutating func tick(_ sekunden: Double) {
        guard laeuft, tor == nil, !fertig, sekunden > 0 else { return }
        let strecke = min(0.05, sekunden) * tempo
        if flug > 0 {
            flug += strecke / 80
            if flug >= 2 { flug = 0 }
        }
        if let stamm = naechster, weg + strecke >= stamm - 56 {
            // Bei einem frühen Sprung gleitet Fini bis zum Stamm und landet davor.
            if flug == 0 || (flug > 1.65 && weg < stamm) {
                weg = max(weg, stamm - 56)
                flug = 0
                return
            }
            if weg + strecke >= stamm { licht += 1 }
        }
        weg = min(Double(etappe + 1) * 1080, weg + strecke)
        if tor != nil { flug = 0 }
    }

    mutating func waehlen(_ zahl: Int) {
        guard let tor else { return }
        guard zahl == tor.ziel else { hilfe = true; return }
        hilfe = false
        etappe += 1
        if fertig { laeuft = false }
    }
}
