public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEvmTypedDataRule: Hashable, Sendable, JSON.Coded {
        public var action: Coinbase.DeveloperPlatform.SignEvmTypedDataRule.Action
        public let operation: Coinbase.DeveloperPlatform.SignEvmTypedDataRule.Operation
        public var criteria: [Coinbase.DeveloperPlatform.SignEvmTypedDataRule.Criteria]

        public init(action: Coinbase.DeveloperPlatform.SignEvmTypedDataRule.Action, criteria: [Coinbase.DeveloperPlatform.SignEvmTypedDataRule.Criteria]) {
            self.action = action
            self.criteria = criteria
            self.operation = .signEvmTypedData
        }

        private init(
            action: Coinbase.DeveloperPlatform.SignEvmTypedDataRule.Action,
            operation: Coinbase.DeveloperPlatform.SignEvmTypedDataRule.Operation,
            criteria: [Coinbase.DeveloperPlatform.SignEvmTypedDataRule.Criteria]
        ) {
            self.action = action
            self.operation = operation
            self.criteria = criteria
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEvmTypedDataRule.Action {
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

extension Coinbase.DeveloperPlatform.SignEvmTypedDataRule.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEvmTypedDataRule.Criteria {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("evmTypedDataField") {
                    return .signEvmTypedDataFieldCriterion(try Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("evmTypedDataVerifyingContract") {
                    return .signEvmTypedDataVerifyingContractCriterion(try Coinbase.DeveloperPlatform.SignEvmTypedDataVerifyingContractCriterion.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .signEvmTypedDataFieldCriterion(let value): try Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.coder.json(value)
                case .signEvmTypedDataVerifyingContractCriterion(let value): try Coinbase.DeveloperPlatform.SignEvmTypedDataVerifyingContractCriterion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.SignEvmTypedDataRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case accept
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.SignEvmTypedDataRule {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEvmTypedData
    }
}

extension Coinbase.DeveloperPlatform.SignEvmTypedDataRule {
    public enum Criteria: Hashable, Sendable, JSON.Coded {
        indirect case signEvmTypedDataFieldCriterion(Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion)
        indirect case signEvmTypedDataVerifyingContractCriterion(Coinbase.DeveloperPlatform.SignEvmTypedDataVerifyingContractCriterion)
        case other(JSON)
    }
}
