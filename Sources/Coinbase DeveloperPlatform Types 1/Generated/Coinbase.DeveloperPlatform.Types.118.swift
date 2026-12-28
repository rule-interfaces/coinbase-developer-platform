public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEndUserEvmHashRule: Hashable, Sendable, JSON.Coded {
        public var action: Coinbase.DeveloperPlatform.SignEndUserEvmHashRule.Action
        public let operation: Coinbase.DeveloperPlatform.SignEndUserEvmHashRule.Operation

        public init(action: Coinbase.DeveloperPlatform.SignEndUserEvmHashRule.Action) {
            self.action = action
            self.operation = .signEndUserEvmHash
        }

        private init(action: Coinbase.DeveloperPlatform.SignEndUserEvmHashRule.Action, operation: Coinbase.DeveloperPlatform.SignEndUserEvmHashRule.Operation) {
            self.action = action
            self.operation = operation
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmHashRule.Action {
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

extension Coinbase.DeveloperPlatform.SignEndUserEvmHashRule.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmHashRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case accept
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmHashRule {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEndUserEvmHash
    }
}
