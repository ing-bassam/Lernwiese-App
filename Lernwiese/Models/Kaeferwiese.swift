import Foundation

/// Durch Umsetzen bleibt die Gesamtmenge immer gleich.
struct Kaeferwiese {
    struct Aufgabe: Equatable {
        let gesamt: Int
        let ziel: Int
        let start: Int
    }

    let aufgaben: [Aufgabe]
    private(set) var nummer = 0
    private(set) var links: Int
    var aufgabe: Aufgabe { aufgaben[min(nummer, aufgaben.count - 1)] }
    var rechts: Int { aufgabe.gesamt - links }
    var fertig: Bool { nummer == aufgaben.count }
    var geloest: Bool { links == aufgabe.ziel }

    init(stufe: Int, saat: UInt64) {
        var zufall = SeededGenerator(seed: saat)
        let niveau = min(2, max(0, stufe))
        let maximum = [5, 8, 10][niveau]
        var auswahl = [Aufgabe]()
        for menge in (maximum - 2)...maximum {
            for ziel in 1..<menge {
                let start = niveau == 0 ? 0 : (ziel * 2 <= menge ? menge : 0)
                auswahl.append(Aufgabe(gesamt: menge, ziel: ziel, start: start))
            }
        }
        let plan = Array(auswahl.shuffled(using: &zufall).prefix(5))
        aufgaben = plan
        links = plan[0].start
    }

    mutating func bewege(nachLinks: Bool) {
        guard !fertig, !geloest else { return }
        links = min(aufgabe.gesamt, max(0, links + (nachLinks ? 1 : -1)))
    }

    /// Nur der letzte gültige Schritt löst die Sternvergabe aus.
    mutating func weiter() -> Bool {
        guard !fertig, geloest else { return false }
        nummer += 1
        if !fertig { links = aufgabe.start }
        return fertig
    }
}
