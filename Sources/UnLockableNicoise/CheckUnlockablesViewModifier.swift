import SwiftUI

public struct CheckUnlockablesViewModifier<SheetContent: View>: ViewModifier {
    let pendingUnlockables: () -> [any Unlockable]
    let sheetContent: (Binding<[any Unlockable]>) -> SheetContent
    let onCompleted: (() -> Void)?

    @State private var unlockables: [any Unlockable] = []
    @State private var isPresented = false

    public init(
        pendingUnlockables: @escaping () -> [any Unlockable],
        sheetContent: @escaping (Binding<[any Unlockable]>) -> SheetContent,
        onCompleted: (() -> Void)? = nil
    ) {
        self.pendingUnlockables = pendingUnlockables
        self.sheetContent = sheetContent
        self.onCompleted = onCompleted
    }

    public func body(content: Content) -> some View {
        content
            .onAppear {
                unlockables = pendingUnlockables()
                if unlockables.isEmpty {
                    onCompleted?()
                } else {
                    isPresented = true
                }
            }
            .sheet(isPresented: $isPresented) {
                sheetContent($unlockables)
                    .onDisappear { onCompleted?() }
            }
    }
}

public extension View {
    func checkUnlockables<S: View>(
        pending: @escaping () -> [any Unlockable],
        @ViewBuilder sheet: @escaping (Binding<[any Unlockable]>) -> S,
        onCompleted: (() -> Void)? = nil
    ) -> some View {
        modifier(CheckUnlockablesViewModifier(
            pendingUnlockables: pending,
            sheetContent: sheet,
            onCompleted: onCompleted
        ))
    }
}
