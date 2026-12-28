public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEndUserEvmAssetRule: Hashable, Sendable, JSON.Coded {
        public var action: Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule.Action
        public let operation: Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule.Operation
        public var criteria: [Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule.Criteria]

        public init(action: Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule.Action, criteria: [Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule.Criteria]) {
            self.action = action
            self.criteria = criteria
            self.operation = .sendEndUserEvmAsset
        }

        private init(
            action: Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule.Action,
            operation: Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule.Operation,
            criteria: [Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule.Criteria]
        ) {
            self.action = action
            self.operation = operation
            self.criteria = criteria
        }
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule.Action {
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

extension Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule.Criteria {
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

extension Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case accept
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEndUserEvmAsset
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule {
    public enum Criteria: Hashable, Sendable, JSON.Coded {
        indirect case evmNetworkCriterion(Coinbase.DeveloperPlatform.EvmNetworkCriterion)
        indirect case evmDataCriterion(Coinbase.DeveloperPlatform.EvmDataCriterion)
        indirect case netUsdChangeCriterion(Coinbase.DeveloperPlatform.NetUSDChangeCriterion)
        case other(JSON)
    }
}
