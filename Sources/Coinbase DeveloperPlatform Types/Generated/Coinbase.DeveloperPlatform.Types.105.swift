public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmDataCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.EvmDataCriterion.TypeValue
        public var abi: Coinbase.DeveloperPlatform.EvmDataCriterion.Abi
        public var conditions: [Coinbase.DeveloperPlatform.EvmDataCondition]

        public init(abi: Coinbase.DeveloperPlatform.EvmDataCriterion.Abi, conditions: [Coinbase.DeveloperPlatform.EvmDataCondition]) {
            self.abi = abi
            self.conditions = conditions
            self.type = .evmData
        }

        private init(type: Coinbase.DeveloperPlatform.EvmDataCriterion.TypeValue, abi: Coinbase.DeveloperPlatform.EvmDataCriterion.Abi, conditions: [Coinbase.DeveloperPlatform.EvmDataCondition]) {
            self.type = type
            self.abi = abi
            self.conditions = conditions
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmDataCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.EvmDataCriterion.Abi.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "erc20": .erc20
            case "erc721": .erc721
            case "erc1155": .erc1155
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .erc20: "erc20"
        case .erc721: "erc721"
        case .erc1155: "erc1155"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmDataCriterion.Abi.List {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .abiFunction(try Coinbase.DeveloperPlatform.AbiFunction.coder.parse(json: json)) }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["type"]) { return .abiInput(try Coinbase.DeveloperPlatform.AbiInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .abiFunction(let value): try Coinbase.DeveloperPlatform.AbiFunction.coder.json(value)
                case .abiInput(let value): try Coinbase.DeveloperPlatform.AbiInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.EvmDataCriterion.Abi {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("erc20"), .string("erc721"), .string("erc1155")].contains(json) {
                    return .choice(try Coinbase.DeveloperPlatform.EvmDataCriterion.Abi.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Coinbase.DeveloperPlatform.EvmDataCriterion.Abi.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Coinbase.DeveloperPlatform.EvmDataCriterion.Abi.Choice.coder.json(value)
                case .list(let value): try JSON.Array(Coinbase.DeveloperPlatform.EvmDataCriterion.Abi.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.EvmDataCriterion.Abi {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case erc20
        case erc721
        case erc1155
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.EvmDataCriterion.Abi {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case abiFunction(Coinbase.DeveloperPlatform.AbiFunction)
        indirect case abiInput(Coinbase.DeveloperPlatform.AbiInput)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.EvmDataCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evmData
    }
}

extension Coinbase.DeveloperPlatform.EvmDataCriterion {
    public enum Abi: Hashable, Sendable, JSON.Coded {
        indirect case choice(Coinbase.DeveloperPlatform.EvmDataCriterion.Abi.Choice)
        indirect case list([Coinbase.DeveloperPlatform.EvmDataCriterion.Abi.List])
        case other(JSON)
    }
}
