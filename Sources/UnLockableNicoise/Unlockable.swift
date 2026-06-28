import Foundation

public protocol Unlockable {
    var listID: Int { get }
    var isLocked: Bool { get set }
    var isAwarded: Bool { get set }
    var name: String? { get }
}
