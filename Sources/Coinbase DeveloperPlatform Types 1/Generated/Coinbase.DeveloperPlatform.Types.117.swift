public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEvmHashRule: Hashable, Sendable, JSON.Coded {
        public var action: Coinbase.DeveloperPlatform.SignEvmHashRule.Action
        public let operation: Coinbase.DeveloperPlatform.SignEvmHashRule.Operation

        public init(action: Coinbase.DeveloperPlatform.SignEvmHashRule.Action) {
            self.action = action
            self.operation = .signEvmHash
        }

        private init(action: Coinbase.DeveloperPlatform.SignEvmHashRule.Action, operation: Coinbase.DeveloperPlatform.SignEvmHashRule.Operation) {
            self.action = action
            self.operation = operation
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEvmHashRule.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "reject": .reject
            case "accept": .accept
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reject: "reject"
        case .accept: "accept"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEvmHashRule.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEvmHashRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case accept
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.SignEvmHashRule {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEvmHash
    }
}
