public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEvmMessageRule: Hashable, Sendable, JSON.Coded {
        public var action: Coinbase.DeveloperPlatform.SignEvmMessageRule.Action
        public let operation: Coinbase.DeveloperPlatform.SignEvmMessageRule.Operation
        public var criteria: [Coinbase.DeveloperPlatform.EvmMessageCriterion]

        public init(action: Coinbase.DeveloperPlatform.SignEvmMessageRule.Action, criteria: [Coinbase.DeveloperPlatform.EvmMessageCriterion]) {
            self.action = action
            self.criteria = criteria
            self.operation = .signEvmMessage
        }

        private init(
            action: Coinbase.DeveloperPlatform.SignEvmMessageRule.Action,
            operation: Coinbase.DeveloperPlatform.SignEvmMessageRule.Operation,
            criteria: [Coinbase.DeveloperPlatform.EvmMessageCriterion]
        ) {
            self.action = action
            self.operation = operation
            self.criteria = criteria
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEvmMessageRule.Action {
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

extension Coinbase.DeveloperPlatform.SignEvmMessageRule.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEvmMessageRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case accept
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.SignEvmMessageRule {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEvmMessage
    }
}
