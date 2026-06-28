import Foundation

public enum UnlockCheck {
    public static func canUnlock(_ unlockable: any Unlockable, eligible: Bool) -> Bool {
        eligible && unlockable.isLocked
    }
}
