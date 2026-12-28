public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MintAddressCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.MintAddressCriterion.TypeValue
        public var addresses: [String]
        public var `operator`: Coinbase.DeveloperPlatform.MintAddressCriterion.Operator

        public init(addresses: [String], operator: Coinbase.DeveloperPlatform.MintAddressCriterion.Operator) {
            self.addresses = addresses
            self.`operator` = `operator`
            self.type = .mintAddress
        }

        private init(type: Coinbase.DeveloperPlatform.MintAddressCriterion.TypeValue, addresses: [String], operator: Coinbase.DeveloperPlatform.MintAddressCriterion.Operator) {
            self.type = type
            self.addresses = addresses
            self.`operator` = `operator`
        }
    }
}

extension Coinbase.DeveloperPlatform.MintAddressCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.MintAddressCriterion.Operator {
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

extension Coinbase.DeveloperPlatform.MintAddressCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mintAddress
    }
}

extension Coinbase.DeveloperPlatform.MintAddressCriterion {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case notIn
        case other(String)
    }
}
