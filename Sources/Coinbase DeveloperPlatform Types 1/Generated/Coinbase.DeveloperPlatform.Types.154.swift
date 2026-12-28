public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capability: Hashable, Sendable, JSON.Coded {
        public var requested: Bool
        public var status: Coinbase.DeveloperPlatform.Capability.Status

        public init(requested: Bool, status: Coinbase.DeveloperPlatform.Capability.Status) {
            self.requested = requested
            self.status = status
        }
    }
}

extension Coinbase.DeveloperPlatform.Capability.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unrequested": .unrequested
            case "pending": .pending
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unrequested: "unrequested"
        case .pending: "pending"
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.Capability {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unrequested
        case pending
        case active
        case inactive
        case other(String)
    }
}
