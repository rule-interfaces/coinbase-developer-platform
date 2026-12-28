public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplAddressCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SplAddressCriterion.TypeValue
        public var addresses: [String]
        public var `operator`: Coinbase.DeveloperPlatform.SplAddressCriterion.Operator

        public init(addresses: [String], operator: Coinbase.DeveloperPlatform.SplAddressCriterion.Operator) {
            self.addresses = addresses
            self.`operator` = `operator`
            self.type = .splAddress
        }

        private init(type: Coinbase.DeveloperPlatform.SplAddressCriterion.TypeValue, addresses: [String], operator: Coinbase.DeveloperPlatform.SplAddressCriterion.Operator) {
            self.type = type
            self.addresses = addresses
            self.`operator` = `operator`
        }
    }
}

extension Coinbase.DeveloperPlatform.SplAddressCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SplAddressCriterion.Operator {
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

extension Coinbase.DeveloperPlatform.SplAddressCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splAddress
    }
}

extension Coinbase.DeveloperPlatform.SplAddressCriterion {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case notIn
        case other(String)
    }
}
