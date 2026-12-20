import XCTest
@testable import Lernwiese

final class KaeferwieseTests: XCTestCase {
    func testAlleAufgabenErreichbarUndNurEinAbschluss() {
        for stufe in 0...2 {
            for saat in 1...100 {
                var spiel = Kaeferwiese(stufe: stufe, saat: UInt64(saat))
                XCTAssertEqual(spiel.aufgaben.count, 5)
                for runde in 0..<5 {
                    XCTAssertFalse(spiel.geloest)
                    XCTAssertFalse(spiel.weiter())
                    for _ in 0..<12 {
                        spiel.bewege(nachLinks: spiel.links < spiel.aufgabe.ziel)
                        XCTAssertEqual(spiel.links + spiel.rechts, spiel.aufgabe.gesamt)
                        XCTAssertGreaterThanOrEqual(min(spiel.links, spiel.rechts), 0)
                    }
                    XCTAssertTrue(spiel.geloest)
                    XCTAssertEqual(spiel.weiter(), runde == 4)
                }
                XCTAssertTrue(spiel.fertig)
                XCTAssertFalse(spiel.weiter())
            }
        }
    }
}
