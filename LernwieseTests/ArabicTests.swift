import XCTest
@testable import Lernwiese

/// Every content check of `ContentTests` again, with the Arabic content.
final class ArabicContentTests: ContentTests {
    override var language: AppLanguage { .arabic }

    override func testCountablesHaveGrammarForOne() {
        let say = ArabicPhrases()
        for thing in Content.countables {
            XCTAssertTrue(thing.one.hasSuffix("واحدة") || thing.one.hasSuffix("واحد"), thing.one)
            XCTAssertNotNil(thing.two, "dual missing for \(thing.singular)")
            XCTAssertEqual(say.amount(thing, 1), thing.one)
            XCTAssertEqual(say.amount(thing, 2), thing.two)
            XCTAssertTrue(say.amount(thing, 3).hasSuffix(thing.plural))
        }
    }

    func testNumberWordsTakeTheOppositeGender() {
        let say = ArabicPhrases()
        let apples = Content.countables.first { $0.emoji == "🍎" }!
        let chicks = Content.countables.first { $0.emoji == "🐥" }!
        XCTAssertEqual(say.amount(apples, 3), "ثلاث تفاحات")
        XCTAssertEqual(say.amount(chicks, 3), "ثلاثة كتاكيت")
        XCTAssertEqual(say.amount(apples, 10), "عشر تفاحات")
        XCTAssertEqual(say.amount(chicks, 8), "ثمانية كتاكيت")
    }

    func testNoPigsInTheArabicContent() {
        let pictures = Content.animals.map(\.picture.emoji) + Content.babies.map(\.parent.emoji)
            + Content.foodPairs.map(\.animal.emoji)
        XCTAssertFalse(pictures.contains("🐖"))
        XCTAssertFalse(pictures.contains("🐷"))
        XCTAssertFalse(pictures.contains("🐗"))
    }

    func testSameHomesAsGerman() {
        XCTAssertEqual(ContentPack.arabic.habitats.map(\.id), ContentPack.german.habitats.map(\.id))
        XCTAssertEqual(ContentPack.arabic.seasons.map(\.icon), ContentPack.german.seasons.map(\.icon))
    }
}

/// Every puzzle check of `ThinkingTests` again, with the Arabic content.
final class ArabicThinkingTests: ThinkingTests {
    override var language: AppLanguage { .arabic }

    func testShapeSentences() {
        let say = ArabicPhrases()
        let ball = Thing("⚽️", "كرة", "الكرة")
        XCTAssertEqual(say.shapeFact(ball, .circle), "شكل الكرة مثل الدائرة.")
        XCTAssertEqual(say.shapeQuestion(ball, next: false), "أين مكان الكرة؟")
        XCTAssertEqual(ShapeKind.triangle.name, "مثلث")
    }

    func testSameGroupsAsGerman() {
        XCTAssertEqual(ThinkingPack.arabic.groups.map(\.id), ThinkingPack.german.groups.map(\.id))
        XCTAssertEqual(ThinkingPack.arabic.groups.map { $0.members.map(\.emoji) },
                       ThinkingPack.german.groups.map { $0.members.map(\.emoji) })
    }
}

/// Every round check of `RoundFactoryTests` again, with the Arabic content.
final class ArabicRoundFactoryTests: RoundFactoryTests {
    override var language: AppLanguage { .arabic }

    override func testSpokenList() {
        XCTAssertEqual(RoundFactory.spokenList(["عِجل"]), "عِجل")
        XCTAssertEqual(RoundFactory.spokenList(["عِجل", "مُهر"]), "عِجل أم مُهر")
        XCTAssertEqual(RoundFactory.spokenList(["عِجل", "مُهر", "جرو"]), "عِجل، مُهر أم جرو")
    }

    /// The games of the worlds Zahlen, Tiere and Natur are fully Arabic: no Latin letters in what is shown or read.
    func testTranslatedGamesHaveNoGermanLeft() {
        let translated: [GameID] = [.counting, .compare, .arithmetic, .habitat, .babies, .seasons, .weather,
                                    .fruitVeg, .growth, .patterns, .shadows, .oddOne]
        let latin = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZäöüÄÖÜß")
        for game in translated {
            for level in 0...2 {
                for seed in 1...50 {
                    var rng = SeededGenerator(seed: UInt64(seed))
                    for round in RoundFactory.rounds(for: game, level: level, using: &rng) {
                        for text in [round.prompt, round.spoken, round.fact] + round.choices.map(\.spokenName) {
                            XCTAssertNil(text.rangeOfCharacter(from: latin), "\(game): \(text)")
                        }
                    }
                }
            }
        }
    }

    func testCountingSentence() {
        let apples = Content.countables.first { $0.emoji == "🍎" }!
        let say = ArabicPhrases()
        XCTAssertEqual(say.countSpoken(apples), "كم تفاحة ترى؟")
        XCTAssertEqual(say.countFact(apples, number: 2), "هنا تفاحتان.")
        XCTAssertEqual(say.arithmeticSpoken(apples, first: 5, second: 2, plus: false),
                       "هنا خمس تفاحات. أُكِلَت تفاحتان. كم بقي؟")
    }
}
