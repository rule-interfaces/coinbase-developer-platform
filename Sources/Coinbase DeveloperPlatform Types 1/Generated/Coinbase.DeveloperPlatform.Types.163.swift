public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSourceWallet: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var network: Coinbase.DeveloperPlatform.PaymentSourceWallet.Network?
        public var asset: String?

        public init(address: String, network: Coinbase.DeveloperPlatform.PaymentSourceWallet.Network? = nil, asset: String? = nil) {
            self.address = address
            self.network = network
            self.asset = asset
        }
    }
}

extension Coinbase.DeveloperPlatform.PaymentSourceWallet.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arbitrum": .arbitrum
            case "arbitrum-sepolia": .arbitrumSepolia
            case "avalanche": .avalanche
            case "base": .base
            case "base-sepolia": .baseSepolia
            case "ethereum": .ethereum
            case "ethereum-sepolia": .ethereumSepolia
            case "optimism": .optimism
            case "optimism-sepolia": .optimismSepolia
            case "polygon": .polygon
            case "polygon-amoy": .polygonAmoy
            case "solana": .solana
            case "solana-devnet": .solanaDevnet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arbitrum: "arbitrum"
        case .arbitrumSepolia: "arbitrum-sepolia"
        case .avalanche: "avalanche"
        case .base: "base"
        case .baseSepolia: "base-sepolia"
        case .ethereum: "ethereum"
        case .ethereumSepolia: "ethereum-sepolia"
        case .optimism: "optimism"
        case .optimismSepolia: "optimism-sepolia"
        case .polygon: "polygon"
        case .polygonAmoy: "polygon-amoy"
        case .solana: "solana"
        case .solanaDevnet: "solana-devnet"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.PaymentSourceWallet {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arbitrum
        case arbitrumSepolia
        case avalanche
        case base
        case baseSepolia
        case ethereum
        case ethereumSepolia
        case optimism
        case optimismSepolia
        case polygon
        case polygonAmoy
        case solana
        case solanaDevnet
        case other(String)
    }
}
