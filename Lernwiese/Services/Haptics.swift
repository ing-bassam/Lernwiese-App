import UIKit

/// Gentle vibrations as feedback. Wrong answers only get a soft tap – never anything that feels like a punishment.
/// The generators are kept and prepared in advance, so the vibration comes exactly with the touch.
@MainActor
enum Haptics {
    private static var isEnabled: Bool {
        AppSettings.shared.hapticsEnabled && !AppSettings.shared.isDemo
    }

    private static let notification = UINotificationFeedbackGenerator()
    private static let soft = UIImpactFeedbackGenerator(style: .soft)
    private static let light = UIImpactFeedbackGenerator(style: .light)

    /// Call when a game appears: wakes the Taptic Engine so the first vibration is not late.
    static func prepare() {
        guard isEnabled else { return }
        notification.prepare()
        soft.prepare()
        light.prepare()
    }

    static func success() {
        guard isEnabled else { return }
        notification.notificationOccurred(.success)
        notification.prepare()
    }

    static func gentle() {
        guard isEnabled else { return }
        soft.impactOccurred(intensity: 0.7)
        soft.prepare()
    }

    static func tap() {
        guard isEnabled else { return }
        light.impactOccurred()
        light.prepare()
    }
}
