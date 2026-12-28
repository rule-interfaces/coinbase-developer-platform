public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_9110

extension Coinbase.DeveloperPlatform {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, type: String?, message: String?, correlation: String?)
        case unreachable
        case unreadable
    }
}
