public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolDataCondition: Hashable, Sendable, JSON.Coded {
        public var instruction: String
        public var params: [Coinbase.DeveloperPlatform.SolDataCondition.Params]?

        public init(instruction: String, params: [Coinbase.DeveloperPlatform.SolDataCondition.Params]? = nil) {
            self.instruction = instruction
            self.params = params
        }
    }
}

extension Coinbase.DeveloperPlatform.SolDataCondition.Params {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["name", "operator", "value"]) {
                    return .solDataParameterCondition(try Coinbase.DeveloperPlatform.SolDataParameterCondition.coder.parse(json: json))
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["name", "operator", "values"]) {
                    return .solDataParameterConditionList(try Coinbase.DeveloperPlatform.SolDataParameterConditionList.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .solDataParameterCondition(let value): try Coinbase.DeveloperPlatform.SolDataParameterCondition.coder.json(value)
                case .solDataParameterConditionList(let value): try Coinbase.DeveloperPlatform.SolDataParameterConditionList.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.SolDataCondition {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case solDataParameterCondition(Coinbase.DeveloperPlatform.SolDataParameterCondition)
        indirect case solDataParameterConditionList(Coinbase.DeveloperPlatform.SolDataParameterConditionList)
        case other(JSON)
    }
}
