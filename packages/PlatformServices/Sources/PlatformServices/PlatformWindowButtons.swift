import Foundation

public enum PlatformWindowButtons {
    private static let key = "macWindowButtons"

    #if os(Windows)
    public static let canBeChosen = true
    #else
    public static let canBeChosen = false
    #endif

    public static var likeMac: Bool {
        get { canBeChosen && UserDefaults.settings.bool(forKey: key) }
        set { UserDefaults.settings.set(newValue, forKey: key) }
    }

    /// A window keeps the frame it was opened with, so a change waits for the next start.
    public static let likeMacAtStart = likeMac
}
