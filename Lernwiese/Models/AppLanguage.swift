import Foundation

/// The language the app speaks. Today only German ships; Arabic (Levantine, right to left) and English are planned.
/// Everything that depends on the language – voice, date format, later the content – asks this type instead of
/// assuming German, so adding a language means adding content, not searching the code.
enum AppLanguage: String, CaseIterable {
    case german = "de"
    case arabic = "ar"
    case english = "en"

    /// The first localisation the app actually ships that matches the device language; German otherwise.
    static var current: AppLanguage {
        if let override { return override }
        let code = Bundle.main.preferredLocalizations.first ?? "de"
        return AppLanguage(rawValue: String(code.prefix(2))) ?? .german
    }

    /// Forces a language – for tests and for checking a translation before it ships. Never set in normal use.
    static var override: AppLanguage?

    /// Locale for dates and numbers shown in the app (weekday names in the parents' area).
    var locale: Locale {
        switch self {
        case .german: return Locale(identifier: "de_DE")
        case .arabic: return Locale(identifier: "ar")
        case .english: return Locale(identifier: "en_GB")
        }
    }

    /// Voices whose language starts with this prefix can read aloud.
    var voicePrefix: String { rawValue }

    /// Preferred regional voice; used as fallback when no better voice is installed.
    /// iOS has no Levantine voice, so Arabic uses the standard Arabic voice ("ar-001").
    var preferredVoiceLanguage: String {
        switch self {
        case .german: return "de-DE"
        case .arabic: return "ar-001"
        case .english: return "en-GB"
        }
    }

    /// Calm, natural-sounding system voices in order of preference.
    var friendlyVoiceNames: [String] {
        switch self {
        case .german: return ["Anna", "Petra", "Helena", "Marlene", "Katja"]
        case .arabic: return ["Laila", "Mariam", "Amira", "Majed"]
        case .english: return ["Kate", "Serena", "Stephanie", "Martha", "Samantha"]
        }
    }

    var isRightToLeft: Bool { self == .arabic }
}
