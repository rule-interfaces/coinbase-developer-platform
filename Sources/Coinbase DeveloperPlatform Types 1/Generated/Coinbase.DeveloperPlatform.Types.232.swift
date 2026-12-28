public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmDataParameterConditionList: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var `operator`: Coinbase.DeveloperPlatform.EvmDataParameterConditionList.Operator
        public var values: [String]

        public init(name: String, operator: Coinbase.DeveloperPlatform.EvmDataParameterConditionList.Operator, values: [String]) {
            self.name = name
            self.`operator` = `operator`
            self.values = values
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmDataParameterConditionList.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in": .`in`
            case "not in": .notIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`in`: "in"
        case .notIn: "not in"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmDataParameterConditionList {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case notIn
        case other(String)
    }
}
