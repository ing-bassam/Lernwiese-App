import Foundation

/// Things to count, compare and calculate with.
struct Countable {
    let emoji: String
    let singular: String
    let plural: String
    /// "ein Apfel" – used instead of "1 Äpfel".
    let one: String
    let leavesOne: String
    let leavesMany: String
    /// Arabic: dual form ("تفاحتان"); unused in German.
    var two: String? = nil
    /// Arabic: numbers 3–10 take the opposite gender of the noun ("ثلاث تفاحات", "ثلاثة عصافير").
    var isFeminine: Bool = false

    var picture: Picture { Picture(emoji: emoji, name: singular) }

    /// "ein Apfel", "3 Äpfel"
    func amount(_ number: Int) -> String {
        number == 1 ? one : "\(number) \(plural)"
    }

    /// "Hier ist ein Apfel", "Hier sind 3 Äpfel"
    func here(_ number: Int) -> String {
        number == 1 ? "Hier ist \(one)" : "Hier sind \(number) \(plural)"
    }
}

struct Habitat: Hashable {
    let id: String
    let picture: Picture
    /// "im Wald"
    let phrase: String
}

struct Animal {
    let picture: Picture
    /// "der Fuchs"
    let subject: String
    let habitat: Habitat
}

struct FoodPair {
    let animal: Picture
    let food: Picture
    let fact: String
}

struct AnimalBaby {
    let parent: Picture
    /// "von der Kuh"
    let ofParent: String
    let baby: String
}

struct Season: Hashable {
    let id: Int
    let name: String
    let icon: String
    let tint: Tint
}

struct SeasonItem {
    let picture: Picture
    let subject: String
    let season: Int
    let fact: String
}

struct WeatherItem {
    let picture: Picture
    let fact: String
    /// False for answers that would also be sensible in other weather (going inside).
    let canBeWrongAnswer: Bool
}

struct Weather {
    let picture: Picture
    let sentence: String
    let isSunny: Bool
    let items: [WeatherItem]
}

struct Produce {
    let picture: Picture
    let subject: String
    let isFruit: Bool
    /// Well-known items for the first level.
    let isCommon: Bool
    let fact: String
}

struct GrowthSequence {
    let steps: [Picture]
    /// Wrong answers that can never be mistaken for a step of this sequence.
    let wrong: [Picture]
    let fact: String
}

/// One language's learning content. Every list is checked for ambiguities in `ContentTests`.
struct ContentPack {
    let countables: [Countable]
    let habitats: [Habitat]
    let animals: [Animal]
    let foodPairs: [FoodPair]
    let babies: [AnimalBaby]
    let seasons: [Season]
    let seasonItems: [SeasonItem]
    let weathers: [Weather]
    let produce: [Produce]
    let growth: [GrowthSequence]
}

/// All learning content in the current app language (see `AppLanguage`).
enum Content {
    static var pack: ContentPack {
        switch AppLanguage.current {
        case .german, .english: return .german
        case .arabic: return .arabic
        }
    }

    static var countables: [Countable] { pack.countables }
    static var habitats: [Habitat] { pack.habitats }
    static var animals: [Animal] { pack.animals }
    static var foodPairs: [FoodPair] { pack.foodPairs }
    static var babies: [AnimalBaby] { pack.babies }
    static var seasons: [Season] { pack.seasons }
    static var seasonItems: [SeasonItem] { pack.seasonItems }
    static var weathers: [Weather] { pack.weathers }
    static var produce: [Produce] { pack.produce }
    static var growth: [GrowthSequence] { pack.growth }

    /// Homes a child could reasonably mix up (some monkeys live in the savanna); never offered together.
    static func areRelated(_ first: Habitat, _ second: Habitat) -> Bool {
        Set([first.id, second.id]) == Set(["jungle", "savanna"])
    }
}
