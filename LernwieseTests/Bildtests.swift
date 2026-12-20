import UIKit
import XCTest
@testable import Lernwiese

final class Bildtests: XCTestCase {
    func testSpielbilderSindImPaket() {
        let spiele = GameID.allCases.map { "Spiel-" + $0.rawValue }
        let motive = Wiesenbild.namen.indices.map { "Motiv-\($0)" }
        for name in spiele + motive + ["Wiesenpfad", "Pieks"] {
            XCTAssertNotNil(UIImage(named: name), name)
        }
    }

    func testMotiveSindVollstaendig() {
        let namen = Set(Wiesenbild.namen)
        XCTAssertEqual(namen.count, 64)
        let paare = Content.foodPairs.flatMap { [$0.animal, $0.food] }
        let tiere = Content.animals.map(\.picture) + Content.babies.map(\.parent)
        let weitere = Content.habitats.map(\.picture) + Content.countables.map(\.picture)
        for motiv in paare + tiere + weitere {
            XCTAssertTrue(namen.contains(motiv.name), motiv.name)
        }
    }
}
