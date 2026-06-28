import Testing
@testable import UnLockableNicoise

private struct StubUnlockable: Unlockable {
    var listID: Int = 0
    var isLocked: Bool
    var isAwarded: Bool = false
    var name: String? = nil
}

@Suite("UnlockDecider")
struct UnlockDeciderTests {

    @Test("locked + eligible unlocks")
    func lockedAndEligible() {
        let item = StubUnlockable(isLocked: true)
        #expect(UnlockCheck.canUnlock(item, eligible: true) == true)
    }

    @Test("locked + not eligible does not unlock")
    func lockedAndNotEligible() {
        let item = StubUnlockable(isLocked: true)
        #expect(UnlockCheck.canUnlock(item, eligible: false) == false)
    }

    @Test("already unlocked + eligible does not unlock")
    func unlockedAndEligible() {
        let item = StubUnlockable(isLocked: false)
        #expect(UnlockCheck.canUnlock(item, eligible: true) == false)
    }

    @Test("already unlocked + not eligible does not unlock")
    func unlockedAndNotEligible() {
        let item = StubUnlockable(isLocked: false)
        #expect(UnlockCheck.canUnlock(item, eligible: false) == false)
    }
}
