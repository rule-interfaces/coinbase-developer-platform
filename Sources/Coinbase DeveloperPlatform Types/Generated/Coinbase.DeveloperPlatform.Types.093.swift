public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEndUserOperationSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SendEndUserOperationSimulationInput.Operation
        @Named("userId")
        public var userId: String
        public var address: String
        public var network: Coinbase.DeveloperPlatform.SendEndUserOperationSimulationInput.Network
        public var calls: [Coinbase.DeveloperPlatform.EvmCall]
        @Named("useCdpPaymaster")
        public var useCdpPaymaster: Bool
        @Named("paymasterUrl")
        public var paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("paymasterContext")
        public var paymasterContext: JSON?
        @Named("dataSuffix")
        public var dataSuffix: String?

        public init(
            userId: String,
            address: String,
            network: Coinbase.DeveloperPlatform.SendEndUserOperationSimulationInput.Network,
            calls: [Coinbase.DeveloperPlatform.EvmCall],
            useCdpPaymaster: Bool,
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            paymasterContext: JSON? = nil,
            dataSuffix: String? = nil
        ) {
            self.userId = userId
            self.address = address
            self.network = network
            self.calls = calls
            self.useCdpPaymaster = useCdpPaymaster
            self.paymasterUrl = paymasterUrl
            self.paymasterContext = paymasterContext
            self.dataSuffix = dataSuffix
            self.operation = .sendEndUserOperation
        }

        private init(
            operation: Coinbase.DeveloperPlatform.SendEndUserOperationSimulationInput.Operation,
            userId: String,
            address: String,
            network: Coinbase.DeveloperPlatform.SendEndUserOperationSimulationInput.Network,
            calls: [Coinbase.DeveloperPlatform.EvmCall],
            useCdpPaymaster: Bool,
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            paymasterContext: JSON?,
            dataSuffix: String?
        ) {
            self.operation = operation
            self.userId = userId
            self.address = address
            self.network = network
            self.calls = calls
            self.useCdpPaymaster = useCdpPaymaster
            self.paymasterUrl = paymasterUrl
            self.paymasterContext = paymasterContext
            self.dataSuffix = dataSuffix
        }
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserOperationSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SendEndUserOperationSimulationInput.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base-sepolia": .baseSepolia
            case "base": .base
            case "arbitrum": .arbitrum
            case "optimism": .optimism
            case "zora": .zora
            case "polygon": .polygon
            case "bnb": .bnb
            case "avalanche": .avalanche
            case "ethereum": .ethereum
            case "ethereum-sepolia": .ethereumSepolia
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .baseSepolia: "base-sepolia"
        case .base: "base"
        case .arbitrum: "arbitrum"
        case .optimism: "optimism"
        case .zora: "zora"
        case .polygon: "polygon"
        case .bnb: "bnb"
        case .avalanche: "avalanche"
        case .ethereum: "ethereum"
        case .ethereumSepolia: "ethereum-sepolia"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserOperationSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEndUserOperation
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserOperationSimulationInput {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case baseSepolia
        case base
        case arbitrum
        case optimism
        case zora
        case polygon
        case bnb
        case avalanche
        case ethereum
        case ethereumSepolia
        case other(String)
    }
}
