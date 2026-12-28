public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmNetworkCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.EvmNetworkCriterion.TypeValue
        public var networks: [Coinbase.DeveloperPlatform.EvmNetworkCriterion.Networks]
        public var `operator`: Coinbase.DeveloperPlatform.EvmNetworkCriterion.Operator

        public init(networks: [Coinbase.DeveloperPlatform.EvmNetworkCriterion.Networks], operator: Coinbase.DeveloperPlatform.EvmNetworkCriterion.Operator) {
            self.networks = networks
            self.`operator` = `operator`
            self.type = .evmNetwork
        }

        private init(
            type: Coinbase.DeveloperPlatform.EvmNetworkCriterion.TypeValue,
            networks: [Coinbase.DeveloperPlatform.EvmNetworkCriterion.Networks],
            operator: Coinbase.DeveloperPlatform.EvmNetworkCriterion.Operator
        ) {
            self.type = type
            self.networks = networks
            self.`operator` = `operator`
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmNetworkCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.EvmNetworkCriterion.Networks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base-sepolia": .baseSepolia
            case "base": .base
            case "ethereum": .ethereum
            case "ethereum-sepolia": .ethereumSepolia
            case "avalanche": .avalanche
            case "polygon": .polygon
            case "optimism": .optimism
            case "arbitrum": .arbitrum
            case "arbitrum-sepolia": .arbitrumSepolia
            case "zora": .zora
            case "bnb": .bnb
            case "world": .world
            case "world-sepolia": .worldSepolia
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .baseSepolia: "base-sepolia"
        case .base: "base"
        case .ethereum: "ethereum"
        case .ethereumSepolia: "ethereum-sepolia"
        case .avalanche: "avalanche"
        case .polygon: "polygon"
        case .optimism: "optimism"
        case .arbitrum: "arbitrum"
        case .arbitrumSepolia: "arbitrum-sepolia"
        case .zora: "zora"
        case .bnb: "bnb"
        case .world: "world"
        case .worldSepolia: "world-sepolia"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmNetworkCriterion.Operator {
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

extension Coinbase.DeveloperPlatform.EvmNetworkCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evmNetwork
    }
}

extension Coinbase.DeveloperPlatform.EvmNetworkCriterion {
    public enum Networks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case baseSepolia
        case base
        case ethereum
        case ethereumSepolia
        case avalanche
        case polygon
        case optimism
        case arbitrum
        case arbitrumSepolia
        case zora
        case bnb
        case world
        case worldSepolia
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.EvmNetworkCriterion {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case notIn
        case other(String)
    }
}
