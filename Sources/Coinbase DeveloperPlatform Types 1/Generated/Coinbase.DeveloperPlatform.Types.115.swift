import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var network: Coinbase.DeveloperPlatform.Token.Network
        @Named("contractAddress")
        public var contractAddress: String
        public var symbol: String?
        public var name: String?

        public init(network: Coinbase.DeveloperPlatform.Token.Network, contractAddress: String, symbol: String? = nil, name: String? = nil) {
            self.network = network
            self.contractAddress = contractAddress
            self.symbol = symbol
            self.name = name
        }
    }
}

extension Coinbase.DeveloperPlatform.Token.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "base-sepolia": .baseSepolia
            case "ethereum": .ethereum
            case "arbitrum": .arbitrum
            case "polygon": .polygon
            case "optimism": .optimism
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base: "base"
        case .baseSepolia: "base-sepolia"
        case .ethereum: "ethereum"
        case .arbitrum: "arbitrum"
        case .polygon: "polygon"
        case .optimism: "optimism"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.Token {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case baseSepolia
        case ethereum
        case arbitrum
        case polygon
        case optimism
        case other(String)
    }
}
