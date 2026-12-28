public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmTypedAddressCondition: Hashable, Sendable, JSON.Coded {
        public var addresses: [String]
        public var `operator`: Coinbase.DeveloperPlatform.EvmTypedAddressCondition.Operator
        public var path: String

        public init(addresses: [String], operator: Coinbase.DeveloperPlatform.EvmTypedAddressCondition.Operator, path: String) {
            self.addresses = addresses
            self.`operator` = `operator`
            self.path = path
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmTypedAddressCondition.Operator {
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

extension Coinbase.DeveloperPlatform.EvmTypedAddressCondition {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case notIn
        case other(String)
    }
}
