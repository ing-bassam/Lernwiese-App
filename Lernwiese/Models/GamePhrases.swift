import Foundation

/// The sentences of the question games in one language. Grammar differs a lot between languages (German articles,
/// Arabic dual and number agreement), so each language builds its own sentences from the content.
/// `RoundFactory` only decides *what* is asked; the phrasebook decides *how* it is said.
protocol GamePhrases {
    // Zählen
    var countPrompt: String { get }
    func countSpoken(_ thing: Countable) -> String
    func countFact(_ thing: Countable, number: Int) -> String

    // Mehr oder weniger
    func comparePrompt(fewer: Bool) -> String
    func compareSpoken(_ thing: Countable, fewer: Bool) -> String
    func compareFact(_ thing: Countable, winner: Int, loser: Int, fewer: Bool) -> String

    // Plus und Minus
    func arithmeticPrompt(plus: Bool) -> String
    func arithmeticSpoken(_ thing: Countable, first: Int, second: Int, plus: Bool) -> String
    func arithmeticFact(first: Int, second: Int, result: Int, plus: Bool) -> String

    // Tiere
    var habitatPrompt: String { get }
    func habitatSpoken(_ animal: Animal) -> String
    func habitatFact(_ animal: Animal) -> String
    var babyPrompt: String { get }
    func babySpoken(_ baby: AnimalBaby, names: [String]) -> String
    func babyFact(_ baby: AnimalBaby) -> String

    // Natur
    var seasonPrompt: String { get }
    func seasonSpoken(_ item: SeasonItem) -> String
    var weatherPrompt: String { get }
    func weatherSpoken(_ weather: Weather) -> String
    var producePrompt: String { get }
    func produceSpoken(_ item: Produce) -> String
    var fruitTitle: String { get }
    var vegetableTitle: String { get }
    func sequenceQuestion(missingIsLast: Bool) -> String

    /// ["Kalb", "Lamm", "Ferkel"] -> "Kalb, Lamm oder Ferkel"
    func spokenList(_ words: [String]) -> String
}

extension AppLanguage {
    var phrases: GamePhrases {
        switch self {
        case .german, .english: return GermanPhrases()
        case .arabic: return ArabicPhrases()
        }
    }
}

struct GermanPhrases: GamePhrases {
    let countPrompt = "Wie viele?"
    func countSpoken(_ thing: Countable) -> String { "Wie viele \(thing.plural) siehst du?" }
    func countFact(_ thing: Countable, number: Int) -> String {
        number == 1 ? "Das ist \(thing.one)." : "Das sind \(number) \(thing.plural)."
    }

    func comparePrompt(fewer: Bool) -> String { fewer ? "Wo sind weniger?" : "Wo sind mehr?" }
    func compareSpoken(_ thing: Countable, fewer: Bool) -> String {
        fewer ? "Wo sind weniger \(thing.plural)?" : "Wo sind mehr \(thing.plural)?"
    }
    func compareFact(_ thing: Countable, winner: Int, loser: Int, fewer: Bool) -> String {
        if fewer {
            let here = winner == 1 ? "Hier ist nur \(thing.one)" : "Hier sind nur \(winner) \(thing.plural)"
            return "\(here), dort sind es \(loser)."
        }
        let there = loser == 1 ? thing.one : "\(loser)"
        return "\(thing.here(winner)), dort nur \(there)."
    }

    func arithmeticPrompt(plus: Bool) -> String { plus ? "Wie viele sind es zusammen?" : "Wie viele bleiben übrig?" }
    func arithmeticSpoken(_ thing: Countable, first: Int, second: Int, plus: Bool) -> String {
        if plus {
            return "\(thing.here(first)). Dazu \(second == 1 ? "kommt" : "kommen") \(thing.amount(second)). Wie viele sind es jetzt?"
        }
        let leaves = second == 1 ? thing.leavesOne : thing.leavesMany
        return "\(thing.here(first)). \(thing.amount(second).capitalizedFirst) \(leaves). Wie viele bleiben übrig?"
    }
    func arithmeticFact(first: Int, second: Int, result: Int, plus: Bool) -> String {
        plus ? "\(first) plus \(second) gleich \(result)." : "\(first) minus \(second) gleich \(result)."
    }

    let habitatPrompt = "Wo wohnt das Tier?"
    func habitatSpoken(_ animal: Animal) -> String { "Wo wohnt \(animal.subject)?" }
    func habitatFact(_ animal: Animal) -> String { "\(animal.subject.capitalizedFirst) wohnt \(animal.habitat.phrase)." }
    let babyPrompt = "Wie heißt das Baby?"
    func babySpoken(_ baby: AnimalBaby, names: [String]) -> String {
        "Wie heißt das Baby \(baby.ofParent)? \(spokenList(names))?"
    }
    func babyFact(_ baby: AnimalBaby) -> String { "Das Baby \(baby.ofParent) heißt \(baby.baby)." }

    let seasonPrompt = "Welche Jahreszeit?"
    func seasonSpoken(_ item: SeasonItem) -> String { "\(item.subject.capitalizedFirst). Zu welcher Jahreszeit passt das?" }
    let weatherPrompt = "Was passt zum Wetter?"
    func weatherSpoken(_ weather: Weather) -> String { "\(weather.sentence) Was passt dazu?" }
    let producePrompt = "Obst oder Gemüse?"
    func produceSpoken(_ item: Produce) -> String { "\(item.subject.capitalizedFirst). Ist das Obst oder Gemüse?" }
    let fruitTitle = "Obst"
    let vegetableTitle = "Gemüse"
    func sequenceQuestion(missingIsLast: Bool) -> String { missingIsLast ? "Was kommt danach?" : "Was fehlt?" }

    func spokenList(_ words: [String]) -> String {
        guard words.count > 1 else { return words.first ?? "" }
        return words.dropLast().joined(separator: ", ") + " oder " + (words.last ?? "")
    }
}

/// Arabic sentences. Built so that nouns mostly stand after "هنا/هناك" (here/there) or after a verb, where they
/// stay in the nominative – this avoids the accusative and genitive endings of the dual.
/// Numbers 3–10 are written as words with the correct gender ("ثلاث تفاحات", "ثلاثة كتاكيت").
struct ArabicPhrases: GamePhrases {
    private static let masculineNumbers = [3: "ثلاثة", 4: "أربعة", 5: "خمسة", 6: "ستة", 7: "سبعة", 8: "ثمانية",
                                           9: "تسعة", 10: "عشرة"]
    private static let feminineNumbers = [3: "ثلاث", 4: "أربع", 5: "خمس", 6: "ست", 7: "سبع", 8: "ثماني",
                                          9: "تسع", 10: "عشر"]

    /// "تفاحة واحدة", "تفاحتان", "ثلاث تفاحات", "ثلاثة كتاكيت"
    func amount(_ thing: Countable, _ number: Int) -> String {
        switch number {
        case 1: return thing.one
        case 2: return thing.two ?? "2 \(thing.plural)"
        case 3...10:
            // Number words take the opposite gender of the noun: feminine noun -> "ثلاث", masculine -> "ثلاثة".
            let word = thing.isFeminine ? Self.feminineNumbers[number] : Self.masculineNumbers[number]
            return "\(word ?? String(number)) \(thing.plural)"
        default: return "\(number) \(thing.singular)"
        }
    }

    let countPrompt = "كم العدد؟"
    func countSpoken(_ thing: Countable) -> String { "كم \(thing.singular) ترى؟" }
    func countFact(_ thing: Countable, number: Int) -> String { "هنا \(amount(thing, number))." }

    func comparePrompt(fewer: Bool) -> String { fewer ? "أين الأقل؟" : "أين الأكثر؟" }
    func compareSpoken(_ thing: Countable, fewer: Bool) -> String {
        fewer ? "في أيّ مجموعة \(thing.plural) أقل؟" : "في أيّ مجموعة \(thing.plural) أكثر؟"
    }
    func compareFact(_ thing: Countable, winner: Int, loser: Int, fewer: Bool) -> String {
        "هنا \(amount(thing, winner))، وهناك \(amount(thing, loser))."
    }

    func arithmeticPrompt(plus: Bool) -> String { plus ? "كم المجموع؟" : "كم بقي؟" }
    func arithmeticSpoken(_ thing: Countable, first: Int, second: Int, plus: Bool) -> String {
        if plus {
            return "هنا \(amount(thing, first))، وهناك \(amount(thing, second)). كم العدد معًا؟"
        }
        // Verb first: singular verb; animals in the plural take the feminine form (stored in leavesMany).
        let leaves = second <= 2 ? thing.leavesOne : thing.leavesMany
        return "هنا \(amount(thing, first)). \(leaves) \(amount(thing, second)). كم بقي؟"
    }
    func arithmeticFact(first: Int, second: Int, result: Int, plus: Bool) -> String {
        plus ? "\(first) زائد \(second) يساوي \(result)." : "\(first) ناقص \(second) يساوي \(result)."
    }

    let habitatPrompt = "أين يعيش الحيوان؟"
    func habitatSpoken(_ animal: Animal) -> String { "أين بيت \(animal.subject)؟" }
    func habitatFact(_ animal: Animal) -> String { "بيت \(animal.subject) \(animal.habitat.phrase)." }
    let babyPrompt = "ما اسم الصغير؟"
    func babySpoken(_ baby: AnimalBaby, names: [String]) -> String {
        "ما اسم صغير \(baby.ofParent)؟ \(spokenList(names))؟"
    }
    func babyFact(_ baby: AnimalBaby) -> String { "صغير \(baby.ofParent) اسمه \(baby.baby)." }

    let seasonPrompt = "أيّ فصل؟"
    func seasonSpoken(_ item: SeasonItem) -> String { "\(item.subject). في أيّ فصل من السنة؟" }
    let weatherPrompt = "ماذا يناسب الطقس؟"
    func weatherSpoken(_ weather: Weather) -> String { "\(weather.sentence) ماذا يناسب هذا الطقس؟" }
    let producePrompt = "فاكهة أم خضار؟"
    func produceSpoken(_ item: Produce) -> String { "\(item.subject). فاكهة أم خضار؟" }
    let fruitTitle = "فاكهة"
    let vegetableTitle = "خضار"
    func sequenceQuestion(missingIsLast: Bool) -> String { missingIsLast ? "ماذا يأتي بعد ذلك؟" : "ماذا ينقص؟" }

    func spokenList(_ words: [String]) -> String {
        guard words.count > 1 else { return words.first ?? "" }
        return words.dropLast().joined(separator: "، ") + " أم " + (words.last ?? "")
    }
}
