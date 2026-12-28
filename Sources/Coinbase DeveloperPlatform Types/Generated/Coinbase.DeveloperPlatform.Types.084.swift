public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEndUserSolTransactionRule: Hashable, Sendable, JSON.Coded {
        public var action: Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule.Action
        public let operation: Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule.Operation
        public var criteria: [Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule.Criteria]

        public init(action: Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule.Action, criteria: [Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule.Criteria]) {
            self.action = action
            self.criteria = criteria
            self.operation = .sendEndUserSolTransaction
        }

        private init(
            action: Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule.Action,
            operation: Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule.Operation,
            criteria: [Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule.Criteria]
        ) {
            self.action = action
            self.operation = operation
            self.criteria = criteria
        }
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule.Action {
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

extension Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule.Criteria {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("solAddress") { return .solAddressCriterion(try Coinbase.DeveloperPlatform.SolAddressCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solValue") { return .solValueCriterion(try Coinbase.DeveloperPlatform.SolValueCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splAddress") { return .splAddressCriterion(try Coinbase.DeveloperPlatform.SplAddressCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splValue") { return .splValueCriterion(try Coinbase.DeveloperPlatform.SplValueCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mintAddress") { return .mintAddressCriterion(try Coinbase.DeveloperPlatform.MintAddressCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solData") { return .solDataCriterion(try Coinbase.DeveloperPlatform.SolDataCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("programId") { return .programIdCriterion(try Coinbase.DeveloperPlatform.ProgramIdCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solNetwork") { return .solNetworkCriterion(try Coinbase.DeveloperPlatform.SolNetworkCriterion.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .solAddressCriterion(let value): try Coinbase.DeveloperPlatform.SolAddressCriterion.coder.json(value)
                case .solValueCriterion(let value): try Coinbase.DeveloperPlatform.SolValueCriterion.coder.json(value)
                case .splAddressCriterion(let value): try Coinbase.DeveloperPlatform.SplAddressCriterion.coder.json(value)
                case .splValueCriterion(let value): try Coinbase.DeveloperPlatform.SplValueCriterion.coder.json(value)
                case .mintAddressCriterion(let value): try Coinbase.DeveloperPlatform.MintAddressCriterion.coder.json(value)
                case .solDataCriterion(let value): try Coinbase.DeveloperPlatform.SolDataCriterion.coder.json(value)
                case .programIdCriterion(let value): try Coinbase.DeveloperPlatform.ProgramIdCriterion.coder.json(value)
                case .solNetworkCriterion(let value): try Coinbase.DeveloperPlatform.SolNetworkCriterion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case accept
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEndUserSolTransaction
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule {
    public enum Criteria: Hashable, Sendable, JSON.Coded {
        indirect case solAddressCriterion(Coinbase.DeveloperPlatform.SolAddressCriterion)
        indirect case solValueCriterion(Coinbase.DeveloperPlatform.SolValueCriterion)
        indirect case splAddressCriterion(Coinbase.DeveloperPlatform.SplAddressCriterion)
        indirect case splValueCriterion(Coinbase.DeveloperPlatform.SplValueCriterion)
        indirect case mintAddressCriterion(Coinbase.DeveloperPlatform.MintAddressCriterion)
        indirect case solDataCriterion(Coinbase.DeveloperPlatform.SolDataCriterion)
        indirect case programIdCriterion(Coinbase.DeveloperPlatform.ProgramIdCriterion)
        indirect case solNetworkCriterion(Coinbase.DeveloperPlatform.SolNetworkCriterion)
        case other(JSON)
    }
}
