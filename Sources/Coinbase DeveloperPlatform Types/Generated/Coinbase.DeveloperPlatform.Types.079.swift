public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEndUserEvmTransactionRule: Hashable, Sendable, JSON.Coded {
        public var action: Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule.Action
        public let operation: Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule.Operation
        public var criteria: [Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule.Criteria]

        public init(action: Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule.Action, criteria: [Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule.Criteria]) {
            self.action = action
            self.criteria = criteria
            self.operation = .signEndUserEvmTransaction
        }

        private init(
            action: Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule.Action,
            operation: Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule.Operation,
            criteria: [Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule.Criteria]
        ) {
            self.action = action
            self.operation = operation
            self.criteria = criteria
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule.Action {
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

extension Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule.Criteria {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ethValue") { return .ethValueCriterion(try Coinbase.DeveloperPlatform.EthValueCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmAddress") { return .evmAddressCriterion(try Coinbase.DeveloperPlatform.EvmAddressCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmData") { return .evmDataCriterion(try Coinbase.DeveloperPlatform.EvmDataCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("netUSDChange") { return .netUsdChangeCriterion(try Coinbase.DeveloperPlatform.NetUSDChangeCriterion.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ethValueCriterion(let value): try Coinbase.DeveloperPlatform.EthValueCriterion.coder.json(value)
                case .evmAddressCriterion(let value): try Coinbase.DeveloperPlatform.EvmAddressCriterion.coder.json(value)
                case .evmDataCriterion(let value): try Coinbase.DeveloperPlatform.EvmDataCriterion.coder.json(value)
                case .netUsdChangeCriterion(let value): try Coinbase.DeveloperPlatform.NetUSDChangeCriterion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case accept
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEndUserEvmTransaction
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule {
    public enum Criteria: Hashable, Sendable, JSON.Coded {
        indirect case ethValueCriterion(Coinbase.DeveloperPlatform.EthValueCriterion)
        indirect case evmAddressCriterion(Coinbase.DeveloperPlatform.EvmAddressCriterion)
        indirect case evmDataCriterion(Coinbase.DeveloperPlatform.EvmDataCriterion)
        indirect case netUsdChangeCriterion(Coinbase.DeveloperPlatform.NetUSDChangeCriterion)
        case other(JSON)
    }
}
