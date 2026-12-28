public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmDataCondition: Hashable, Sendable, JSON.Coded {
        public var function: String
        public var params: [Coinbase.DeveloperPlatform.EvmDataCondition.Params]?

        public init(function: String, params: [Coinbase.DeveloperPlatform.EvmDataCondition.Params]? = nil) {
            self.function = function
            self.params = params
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmDataCondition.Params {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["name", "operator", "value"]) {
                    return .evmDataParameterCondition(try Coinbase.DeveloperPlatform.EvmDataParameterCondition.coder.parse(json: json))
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["name", "operator", "values"]) {
                    return .evmDataParameterConditionList(try Coinbase.DeveloperPlatform.EvmDataParameterConditionList.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evmDataParameterCondition(let value): try Coinbase.DeveloperPlatform.EvmDataParameterCondition.coder.json(value)
                case .evmDataParameterConditionList(let value): try Coinbase.DeveloperPlatform.EvmDataParameterConditionList.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.EvmDataCondition {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case evmDataParameterCondition(Coinbase.DeveloperPlatform.EvmDataParameterCondition)
        indirect case evmDataParameterConditionList(Coinbase.DeveloperPlatform.EvmDataParameterConditionList)
        case other(JSON)
    }
}
