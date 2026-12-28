import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEvmTypedDataFieldCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.TypeValue
        public var types: Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.Types
        public var conditions: [Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.Conditions]

        public init(types: Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.Types, conditions: [Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.Conditions]) {
            self.types = types
            self.conditions = conditions
            self.type = .evmTypedDataField
        }

        private init(
            type: Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.TypeValue,
            types: Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.Types,
            conditions: [Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.Conditions]
        ) {
            self.type = type
            self.types = types
            self.conditions = conditions
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.Types {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypesValue: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: String?

        public init(name: String? = nil, type: String? = nil) {
            self.name = name
            self.type = type
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.Conditions {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["addresses", "operator", "path"]) {
                    return .evmTypedAddressCondition(try Coinbase.DeveloperPlatform.EvmTypedAddressCondition.coder.parse(json: json))
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["value", "operator", "path"]) {
                    return .evmTypedNumericalCondition(try Coinbase.DeveloperPlatform.EvmTypedNumericalCondition.coder.parse(json: json))
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["match", "path"]) {
                    return .evmTypedStringCondition(try Coinbase.DeveloperPlatform.EvmTypedStringCondition.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evmTypedAddressCondition(let value): try Coinbase.DeveloperPlatform.EvmTypedAddressCondition.coder.json(value)
                case .evmTypedNumericalCondition(let value): try Coinbase.DeveloperPlatform.EvmTypedNumericalCondition.coder.json(value)
                case .evmTypedStringCondition(let value): try Coinbase.DeveloperPlatform.EvmTypedStringCondition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evmTypedDataField
    }
}

extension Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Types: Hashable, Sendable, JSON.Coded {
        public var types: [String: [Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.Types.TypesValue]]
        @Named("primaryType")
        public var primaryType: String

        public init(types: [String: [Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.Types.TypesValue]], primaryType: String) {
            self.types = types
            self.primaryType = primaryType
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case evmTypedAddressCondition(Coinbase.DeveloperPlatform.EvmTypedAddressCondition)
        indirect case evmTypedNumericalCondition(Coinbase.DeveloperPlatform.EvmTypedNumericalCondition)
        indirect case evmTypedStringCondition(Coinbase.DeveloperPlatform.EvmTypedStringCondition)
        case other(JSON)
    }
}
