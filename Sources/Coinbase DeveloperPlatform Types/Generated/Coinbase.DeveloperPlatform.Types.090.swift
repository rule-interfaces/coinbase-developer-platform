public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferRule: Hashable, Sendable, JSON.Coded {
        public var action: Coinbase.DeveloperPlatform.TransferRule.Action
        public let operation: Coinbase.DeveloperPlatform.TransferRule.Operation
        public var criteria: [Coinbase.DeveloperPlatform.TransferRule.Criteria]

        public init(action: Coinbase.DeveloperPlatform.TransferRule.Action, criteria: [Coinbase.DeveloperPlatform.TransferRule.Criteria]) {
            self.action = action
            self.criteria = criteria
            self.operation = .transfer
        }

        private init(
            action: Coinbase.DeveloperPlatform.TransferRule.Action,
            operation: Coinbase.DeveloperPlatform.TransferRule.Operation,
            criteria: [Coinbase.DeveloperPlatform.TransferRule.Criteria]
        ) {
            self.action = action
            self.operation = operation
            self.criteria = criteria
        }
    }
}

extension Coinbase.DeveloperPlatform.TransferRule.Action {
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

extension Coinbase.DeveloperPlatform.TransferRule.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.TransferRule.Criteria {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("transferAmount") { return .transferAmountCriterion(try Coinbase.DeveloperPlatform.TransferAmountCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmAddress") { return .evmAddressCriterion(try Coinbase.DeveloperPlatform.EvmAddressCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmNetwork") { return .evmNetworkCriterion(try Coinbase.DeveloperPlatform.EvmNetworkCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solAddress") { return .solAddressCriterion(try Coinbase.DeveloperPlatform.SolAddressCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solNetwork") { return .solNetworkCriterion(try Coinbase.DeveloperPlatform.SolNetworkCriterion.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evmAddressCriterion(let value): try Coinbase.DeveloperPlatform.EvmAddressCriterion.coder.json(value)
                case .evmNetworkCriterion(let value): try Coinbase.DeveloperPlatform.EvmNetworkCriterion.coder.json(value)
                case .solAddressCriterion(let value): try Coinbase.DeveloperPlatform.SolAddressCriterion.coder.json(value)
                case .solNetworkCriterion(let value): try Coinbase.DeveloperPlatform.SolNetworkCriterion.coder.json(value)
                case .transferAmountCriterion(let value): try Coinbase.DeveloperPlatform.TransferAmountCriterion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.TransferRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case accept
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.TransferRule {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transfer
    }
}

extension Coinbase.DeveloperPlatform.TransferRule {
    public enum Criteria: Hashable, Sendable, JSON.Coded {
        indirect case evmAddressCriterion(Coinbase.DeveloperPlatform.EvmAddressCriterion)
        indirect case evmNetworkCriterion(Coinbase.DeveloperPlatform.EvmNetworkCriterion)
        indirect case solAddressCriterion(Coinbase.DeveloperPlatform.SolAddressCriterion)
        indirect case solNetworkCriterion(Coinbase.DeveloperPlatform.SolNetworkCriterion)
        indirect case transferAmountCriterion(Coinbase.DeveloperPlatform.TransferAmountCriterion)
        case other(JSON)
    }
}
