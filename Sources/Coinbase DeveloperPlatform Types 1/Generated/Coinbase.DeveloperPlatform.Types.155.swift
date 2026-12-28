public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DepositDestinationCrypto: Hashable, Sendable, JSON.Coded {
        public var network: Coinbase.DeveloperPlatform.DepositDestinationCrypto.Network
        public var address: String

        public init(network: Coinbase.DeveloperPlatform.DepositDestinationCrypto.Network, address: String) {
            self.network = network
            self.address = address
        }
    }
}

extension Coinbase.DeveloperPlatform.DepositDestinationCrypto.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "ethereum": .ethereum
            case "solana": .solana
            case "arbitrum": .arbitrum
            case "optimism": .optimism
            case "polygon": .polygon
            case "monad": .monad
            case "sui": .sui
            case "avacchain": .avacchain
            case "tempo": .tempo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base: "base"
        case .ethereum: "ethereum"
        case .solana: "solana"
        case .arbitrum: "arbitrum"
        case .optimism: "optimism"
        case .polygon: "polygon"
        case .monad: "monad"
        case .sui: "sui"
        case .avacchain: "avacchain"
        case .tempo: "tempo"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.DepositDestinationCrypto {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case ethereum
        case solana
        case arbitrum
        case optimism
        case polygon
        case monad
        case sui
        case avacchain
        case tempo
        case other(String)
    }
}
