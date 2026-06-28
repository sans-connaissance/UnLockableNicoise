import SwiftUI
import UnLockableNicoise

struct SampleUnlockable: Unlockable, Identifiable {
    var listID: Int
    var isLocked: Bool
    var isAwarded: Bool = false
    var name: String?
    var id: Int { listID }
}

@MainActor
@Observable
final class DemoState {
    var first = SampleUnlockable(listID: 1, isLocked: true, name: "First")
    var second = SampleUnlockable(listID: 2, isLocked: true, name: "Second")
    var lastMessage: String = "Press a button to try unlocking."

    func pressFirst() {
        if UnlockCheck.canUnlock(first, eligible: true) {
            first.isLocked = false
            first.isAwarded = true
            lastMessage = "Unlocked First."
        } else {
            lastMessage = "First is already unlocked."
        }
    }

    func pressSecond() {
        let eligible = !first.isLocked
        if UnlockCheck.canUnlock(second, eligible: eligible) {
            second.isLocked = false
            second.isAwarded = true
            lastMessage = "Unlocked Second."
        } else if !eligible {
            lastMessage = "Unlock First before Second."
        } else {
            lastMessage = "Second is already unlocked."
        }
    }
}

struct ContentView: View {
    @State private var state = DemoState()

    var body: some View {
        VStack(spacing: 20) {
            Text("UnLockable Demo")
                .font(.title)

            row(for: state.first)
            row(for: state.second)

            HStack(spacing: 12) {
                Button("Unlock First") { state.pressFirst() }
                Button("Unlock Second") { state.pressSecond() }
            }
            .buttonStyle(.borderedProminent)

            Text(state.lastMessage)
                .font(.callout)
                .foregroundStyle(.secondary)
        }
        .padding(40)
        .frame(minWidth: 360, minHeight: 240)
    }

    @ViewBuilder
    private func row(for item: SampleUnlockable) -> some View {
        HStack {
            Text(item.name ?? "Unnamed")
            Spacer()
            Text(item.isLocked ? "Locked" : "Unlocked")
                .foregroundStyle(item.isLocked ? .red : .green)
        }
        .frame(maxWidth: 240)
    }
}

@main
struct UnLockableNicoiseDemoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
