import XCTest
@testable import Lernwiese

final class LichtpfadTests: XCTestCase {
    func testAlleWegeMitUndOhneFrueheSpruenge() {
        for stufe in 0...2 {
            for saat in 0..<32 {
                var lauf = Lichtpfad(stufe: stufe, saat: UInt64(saat))
                lauf.tick(1)
                XCTAssertEqual(lauf.weg, 0)
                lauf.tippen()
                for bild in 0..<3000 {
                    if lauf.fertig { break }
                    if let tor = lauf.tor {
                        XCTAssertEqual(lauf.licht, (lauf.etappe + 1) * 3)
                        XCTAssertEqual(tor.auswahl.filter { $0 == tor.ziel }.count, 1)
                        XCTAssertEqual(tor.folge.last! + tor.schritt, tor.ziel)
                        lauf.waehlen(tor.auswahl.first { $0 != tor.ziel }!)
                        XCTAssertTrue(lauf.hilfe)
                        let ort = lauf.weg
                        lauf.tick(0.1)
                        XCTAssertEqual(lauf.weg, ort)
                        lauf.waehlen(tor.ziel)
                        XCTAssertFalse(lauf.hilfe)
                    }
                    let vorher = lauf.weg
                    lauf.tick(saat.isMultiple(of: 2) ? 0.016 : 0.05)
                    if lauf.weg == vorher || bild.isMultiple(of: 41) && saat > 10 { lauf.tippen() }
                    XCTAssertGreaterThanOrEqual(lauf.weg, vorher)
                }
                XCTAssertTrue(lauf.fertig)
                XCTAssertEqual(lauf.licht, 9)
                lauf.tippen()
                XCTAssertFalse(lauf.laeuft)
            }
        }
    }

    func testOhneEileUndOhneDoppelsprung() {
        var lauf = Lichtpfad(stufe: 0, saat: 12)
        lauf.tippen()
        for _ in 0..<1000 { lauf.tick(0.03) }
        XCTAssertEqual(lauf.licht, 0)
        XCTAssertEqual(lauf.weg, lauf.staemme[0] - 56, accuracy: 0.001)
        lauf.tippen()
        lauf.tick(0.03)
        let hoehe = lauf.hoehe
        lauf.tippen()
        XCTAssertEqual(lauf.hoehe, hoehe)
    }

    func testSanfteAnsagen() {
        XCTAssertEqual(SpeechStyle.vorlesetext("Prima! 4 − 1 = 3"), "Prima. 4 minus 1 ist gleich 3")
        XCTAssertEqual(SpeechStyle.vorlesetext("2 + 3"), "2 plus 3")
        XCTAssertGreaterThanOrEqual(SpeechStyle.pauseBetweenSentences, 0.35)
    }
}
