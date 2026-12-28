public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisbursementWalletTarget: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var network: Coinbase.DeveloperPlatform.DisbursementWalletTarget.Network

        public init(address: String, network: Coinbase.DeveloperPlatform.DisbursementWalletTarget.Network) {
            self.address = address
            self.network = network
        }
    }
}

extension Coinbase.DeveloperPlatform.DisbursementWalletTarget.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "ethereum": .ethereum
            case "solana": .solana
            case "aptos": .aptos
            case "arbitrum": .arbitrum
            case "arbitrum-sepolia": .arbitrumSepolia
            case "optimism": .optimism
            case "polygon": .polygon
            case "world": .world
            case "world-sepolia": .worldSepolia
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base: "base"
        case .ethereum: "ethereum"
        case .solana: "solana"
        case .aptos: "aptos"
        case .arbitrum: "arbitrum"
        case .arbitrumSepolia: "arbitrum-sepolia"
        case .optimism: "optimism"
        case .polygon: "polygon"
        case .world: "world"
        case .worldSepolia: "world-sepolia"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.DisbursementWalletTarget {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case ethereum
        case solana
        case aptos
        case arbitrum
        case arbitrumSepolia
        case optimism
        case polygon
        case world
        case worldSepolia
        case other(String)
    }
}
