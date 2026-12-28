public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolNetworkCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SolNetworkCriterion.TypeValue
        public var networks: [Coinbase.DeveloperPlatform.SolNetworkCriterion.Networks]
        public var `operator`: Coinbase.DeveloperPlatform.SolNetworkCriterion.Operator

        public init(networks: [Coinbase.DeveloperPlatform.SolNetworkCriterion.Networks], operator: Coinbase.DeveloperPlatform.SolNetworkCriterion.Operator) {
            self.networks = networks
            self.`operator` = `operator`
            self.type = .solNetwork
        }

        private init(
            type: Coinbase.DeveloperPlatform.SolNetworkCriterion.TypeValue,
            networks: [Coinbase.DeveloperPlatform.SolNetworkCriterion.Networks],
            operator: Coinbase.DeveloperPlatform.SolNetworkCriterion.Operator
        ) {
            self.type = type
            self.networks = networks
            self.`operator` = `operator`
        }
    }
}

extension Coinbase.DeveloperPlatform.SolNetworkCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SolNetworkCriterion.Networks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "solana-devnet": .solanaDevnet
            case "solana": .solana
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .solanaDevnet: "solana-devnet"
        case .solana: "solana"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.SolNetworkCriterion.Operator {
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

extension Coinbase.DeveloperPlatform.SolNetworkCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case solNetwork
    }
}

extension Coinbase.DeveloperPlatform.SolNetworkCriterion {
    public enum Networks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case solanaDevnet
        case solana
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.SolNetworkCriterion {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case notIn
        case other(String)
    }
}
