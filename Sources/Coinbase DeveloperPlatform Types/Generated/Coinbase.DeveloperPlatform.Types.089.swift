public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEndUserEvmSwapRule: Hashable, Sendable, JSON.Coded {
        public var action: Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule.Action
        public let operation: Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule.Operation
        public var criteria: [Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule.Criteria]

        public init(action: Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule.Action, criteria: [Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule.Criteria]) {
            self.action = action
            self.criteria = criteria
            self.operation = .createEndUserEvmSwap
        }

        private init(
            action: Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule.Action,
            operation: Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule.Operation,
            criteria: [Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule.Criteria]
        ) {
            self.action = action
            self.operation = operation
            self.criteria = criteria
        }
    }
}

extension Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule.Action {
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

extension Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule.Criteria {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("evmNetwork") { return .evmNetworkCriterion(try Coinbase.DeveloperPlatform.EvmNetworkCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmData") { return .evmDataCriterion(try Coinbase.DeveloperPlatform.EvmDataCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("netUSDChange") { return .netUsdChangeCriterion(try Coinbase.DeveloperPlatform.NetUSDChangeCriterion.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evmNetworkCriterion(let value): try Coinbase.DeveloperPlatform.EvmNetworkCriterion.coder.json(value)
                case .evmDataCriterion(let value): try Coinbase.DeveloperPlatform.EvmDataCriterion.coder.json(value)
                case .netUsdChangeCriterion(let value): try Coinbase.DeveloperPlatform.NetUSDChangeCriterion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case accept
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createEndUserEvmSwap
    }
}

extension Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule {
    public enum Criteria: Hashable, Sendable, JSON.Coded {
        indirect case evmNetworkCriterion(Coinbase.DeveloperPlatform.EvmNetworkCriterion)
        indirect case evmDataCriterion(Coinbase.DeveloperPlatform.EvmDataCriterion)
        indirect case netUsdChangeCriterion(Coinbase.DeveloperPlatform.NetUSDChangeCriterion)
        case other(JSON)
    }
}
