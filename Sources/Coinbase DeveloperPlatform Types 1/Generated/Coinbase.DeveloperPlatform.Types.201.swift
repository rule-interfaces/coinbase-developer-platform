import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DepositDestinationTargetOnchainAddress: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var network: Coinbase.DeveloperPlatform.DepositDestinationTargetOnchainAddress.Network
        public var asset: String
        @Named("destinationTag")
        public var destinationTag: String?

        public init(address: String, network: Coinbase.DeveloperPlatform.DepositDestinationTargetOnchainAddress.Network, asset: String, destinationTag: String? = nil) {
            self.address = address
            self.network = network
            self.asset = asset
            self.destinationTag = destinationTag
        }
    }
}

extension Coinbase.DeveloperPlatform.DepositDestinationTargetOnchainAddress.Network {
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

extension Coinbase.DeveloperPlatform.DepositDestinationTargetOnchainAddress {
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
