public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEndUserEvmAssetSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput.Operation
        @Named("userId")
        public var userId: String
        public var address: String
        public let asset: Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput.Asset
        public var to: String
        public var amount: String
        public var network: Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput.Network
        @Named("useCdpPaymaster")
        public var useCdpPaymaster: Bool?
        @Named("paymasterUrl")
        public var paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("paymasterContext")
        public var paymasterContext: JSON?

        public init(
            userId: String,
            address: String,
            to: String,
            amount: String,
            network: Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput.Network,
            useCdpPaymaster: Bool? = nil,
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            paymasterContext: JSON? = nil
        ) {
            self.userId = userId
            self.address = address
            self.to = to
            self.amount = amount
            self.network = network
            self.useCdpPaymaster = useCdpPaymaster
            self.paymasterUrl = paymasterUrl
            self.paymasterContext = paymasterContext
            self.operation = .sendEndUserEvmAsset
            self.asset = .usdc
        }

        private init(
            operation: Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput.Operation,
            userId: String,
            address: String,
            asset: Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput.Asset,
            to: String,
            amount: String,
            network: Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput.Network,
            useCdpPaymaster: Bool?,
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            paymasterContext: JSON?
        ) {
            self.operation = operation
            self.userId = userId
            self.address = address
            self.asset = asset
            self.to = to
            self.amount = amount
            self.network = network
            self.useCdpPaymaster = useCdpPaymaster
            self.paymasterUrl = paymasterUrl
            self.paymasterContext = paymasterContext
        }
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput.Asset {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "base-sepolia": .baseSepolia
            case "ethereum": .ethereum
            case "ethereum-sepolia": .ethereumSepolia
            case "avalanche": .avalanche
            case "polygon": .polygon
            case "optimism": .optimism
            case "arbitrum": .arbitrum
            case "arbitrum-sepolia": .arbitrumSepolia
            case "world": .world
            case "world-sepolia": .worldSepolia
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base: "base"
        case .baseSepolia: "base-sepolia"
        case .ethereum: "ethereum"
        case .ethereumSepolia: "ethereum-sepolia"
        case .avalanche: "avalanche"
        case .polygon: "polygon"
        case .optimism: "optimism"
        case .arbitrum: "arbitrum"
        case .arbitrumSepolia: "arbitrum-sepolia"
        case .world: "world"
        case .worldSepolia: "world-sepolia"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEndUserEvmAsset
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput {
    public enum Asset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usdc
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case baseSepolia
        case ethereum
        case ethereumSepolia
        case avalanche
        case polygon
        case optimism
        case arbitrum
        case arbitrumSepolia
        case world
        case worldSepolia
        case other(String)
    }
}
