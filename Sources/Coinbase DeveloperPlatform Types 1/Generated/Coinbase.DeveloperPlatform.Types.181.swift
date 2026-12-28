public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmAddressCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.EvmAddressCriterion.TypeValue
        public var addresses: [String]
        public var `operator`: Coinbase.DeveloperPlatform.EvmAddressCriterion.Operator

        public init(addresses: [String], operator: Coinbase.DeveloperPlatform.EvmAddressCriterion.Operator) {
            self.addresses = addresses
            self.`operator` = `operator`
            self.type = .evmAddress
        }

        private init(type: Coinbase.DeveloperPlatform.EvmAddressCriterion.TypeValue, addresses: [String], operator: Coinbase.DeveloperPlatform.EvmAddressCriterion.Operator) {
            self.type = type
            self.addresses = addresses
            self.`operator` = `operator`
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmAddressCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.EvmAddressCriterion.Operator {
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

extension Coinbase.DeveloperPlatform.EvmAddressCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evmAddress
    }
}

extension Coinbase.DeveloperPlatform.EvmAddressCriterion {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case notIn
        case other(String)
    }
}
