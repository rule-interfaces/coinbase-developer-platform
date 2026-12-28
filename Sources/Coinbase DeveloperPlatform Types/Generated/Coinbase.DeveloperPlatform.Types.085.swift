public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEndUserSolMessageRule: Hashable, Sendable, JSON.Coded {
        public var action: Coinbase.DeveloperPlatform.SignEndUserSolMessageRule.Action
        public let operation: Coinbase.DeveloperPlatform.SignEndUserSolMessageRule.Operation
        public var criteria: [Coinbase.DeveloperPlatform.SolMessageCriterion]

        public init(action: Coinbase.DeveloperPlatform.SignEndUserSolMessageRule.Action, criteria: [Coinbase.DeveloperPlatform.SolMessageCriterion]) {
            self.action = action
            self.criteria = criteria
            self.operation = .signEndUserSolMessage
        }

        private init(
            action: Coinbase.DeveloperPlatform.SignEndUserSolMessageRule.Action,
            operation: Coinbase.DeveloperPlatform.SignEndUserSolMessageRule.Operation,
            criteria: [Coinbase.DeveloperPlatform.SolMessageCriterion]
        ) {
            self.action = action
            self.operation = operation
            self.criteria = criteria
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserSolMessageRule.Action {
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

extension Coinbase.DeveloperPlatform.SignEndUserSolMessageRule.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEndUserSolMessageRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case accept
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserSolMessageRule {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEndUserSolMessage
    }
}
