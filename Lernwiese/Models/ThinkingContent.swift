import Foundation

/// A picture with the article, for sentences like "Das ist die Giraffe."
struct Thing: Hashable {
    let emoji: String
    let name: String
    /// "die Giraffe"
    let subject: String

    init(_ emoji: String, _ name: String, _ subject: String) {
        self.emoji = emoji
        self.name = name
        self.subject = subject
    }

    var picture: Picture { Picture(emoji: emoji, name: name) }
}

/// Things that belong together, for "Was passt nicht?".
struct ThingGroup {
    let id: String
    /// "Die anderen sind alle …"
    let label: String
    let members: [Thing]
}

enum ShapeKind: String, CaseIterable, Identifiable {
    case circle, square, triangle, star, heart

    var id: String { rawValue }

    /// "Kreis", "دائرة" – in the app language.
    var name: String { AppLanguage.current.phrases.shapeName(self) }

    var tint: Tint {
        switch self {
        case .circle: return .blue
        case .square: return .orange
        case .triangle: return .green
        case .star: return .yellow
        case .heart: return .pink
        }
    }

    /// Outlines offered on each level: 3, 4, then all 5.
    static func shapes(level: Int) -> [ShapeKind] {
        Array(allCases.prefix(3 + max(0, min(level, 2))))
    }
}

struct ShapeItem: Hashable {
    let thing: Thing
    let shape: ShapeKind
}

/// One language's puzzle content.
struct ThinkingPack {
    let shapeItems: [ShapeItem]
    /// Pictures that are easy to tell apart by colour and form.
    let patternPieces: [Picture]
    let shadowAnimals: [Thing]
    let shadowObjects: [Thing]
    let groups: [ThingGroup]
}

enum ThinkingContent {
    static var pack: ThinkingPack {
        switch AppLanguage.current {
        case .german, .english: return .german
        case .arabic: return .arabic
        }
    }

    static var shapeItems: [ShapeItem] { pack.shapeItems }
    static var patternPieces: [Picture] { pack.patternPieces }
    static var shadowAnimals: [Thing] { pack.shadowAnimals }
    static var shadowObjects: [Thing] { pack.shadowObjects }
    static var groups: [ThingGroup] { pack.groups }

    /// Repeating units per level, as positions in the unit: AB; AAB and ABC; ABB, AABB and ABCD.
    static let patternUnits: [[[Int]]] = [
        [[0, 1]],
        [[0, 0, 1], [0, 1, 2]],
        [[0, 1, 1], [0, 0, 1, 1], [0, 1, 2, 3]],
    ]

    /// Groups that are too close for the youngest (fruit and vegetables); only mixed on the hardest level.
    static func areClose(_ first: ThingGroup, _ second: ThingGroup) -> Bool {
        Set([first.id, second.id]) == Set(["fruit", "vegetables"])
    }
}
