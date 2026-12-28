public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEndUserSolAssetRule: Hashable, Sendable, JSON.Coded {
        public var action: Coinbase.DeveloperPlatform.SendEndUserSolAssetRule.Action
        public let operation: Coinbase.DeveloperPlatform.SendEndUserSolAssetRule.Operation
        public var criteria: [Coinbase.DeveloperPlatform.SendEndUserSolAssetRule.Criteria]

        public init(action: Coinbase.DeveloperPlatform.SendEndUserSolAssetRule.Action, criteria: [Coinbase.DeveloperPlatform.SendEndUserSolAssetRule.Criteria]) {
            self.action = action
            self.criteria = criteria
            self.operation = .sendEndUserSolAsset
        }

        private init(
            action: Coinbase.DeveloperPlatform.SendEndUserSolAssetRule.Action,
            operation: Coinbase.DeveloperPlatform.SendEndUserSolAssetRule.Operation,
            criteria: [Coinbase.DeveloperPlatform.SendEndUserSolAssetRule.Criteria]
        ) {
            self.action = action
            self.operation = operation
            self.criteria = criteria
        }
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolAssetRule.Action {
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

extension Coinbase.DeveloperPlatform.SendEndUserSolAssetRule.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolAssetRule.Criteria {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("splAddress") { return .splAddressCriterion(try Coinbase.DeveloperPlatform.SplAddressCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splValue") { return .splValueCriterion(try Coinbase.DeveloperPlatform.SplValueCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solData") { return .solDataCriterion(try Coinbase.DeveloperPlatform.SolDataCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solNetwork") { return .solNetworkCriterion(try Coinbase.DeveloperPlatform.SolNetworkCriterion.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .splAddressCriterion(let value): try Coinbase.DeveloperPlatform.SplAddressCriterion.coder.json(value)
                case .splValueCriterion(let value): try Coinbase.DeveloperPlatform.SplValueCriterion.coder.json(value)
                case .solDataCriterion(let value): try Coinbase.DeveloperPlatform.SolDataCriterion.coder.json(value)
                case .solNetworkCriterion(let value): try Coinbase.DeveloperPlatform.SolNetworkCriterion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolAssetRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case accept
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolAssetRule {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEndUserSolAsset
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolAssetRule {
    public enum Criteria: Hashable, Sendable, JSON.Coded {
        indirect case splAddressCriterion(Coinbase.DeveloperPlatform.SplAddressCriterion)
        indirect case splValueCriterion(Coinbase.DeveloperPlatform.SplValueCriterion)
        indirect case solDataCriterion(Coinbase.DeveloperPlatform.SolDataCriterion)
        indirect case solNetworkCriterion(Coinbase.DeveloperPlatform.SolNetworkCriterion)
        case other(JSON)
    }
}
