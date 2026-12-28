public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrepareUserOperationSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.PrepareUserOperationSimulationInput.Operation
        public var address: String
        public var network: Coinbase.DeveloperPlatform.PrepareUserOperationSimulationInput.Network
        public var calls: [Coinbase.DeveloperPlatform.EvmCall]
        @Named("paymasterUrl")
        public var paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("paymasterContext")
        public var paymasterContext: JSON?
        @Named("dataSuffix")
        public var dataSuffix: String?

        public init(
            address: String,
            network: Coinbase.DeveloperPlatform.PrepareUserOperationSimulationInput.Network,
            calls: [Coinbase.DeveloperPlatform.EvmCall],
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            paymasterContext: JSON? = nil,
            dataSuffix: String? = nil
        ) {
            self.address = address
            self.network = network
            self.calls = calls
            self.paymasterUrl = paymasterUrl
            self.paymasterContext = paymasterContext
            self.dataSuffix = dataSuffix
            self.operation = .prepareUserOperation
        }

        private init(
            operation: Coinbase.DeveloperPlatform.PrepareUserOperationSimulationInput.Operation,
            address: String,
            network: Coinbase.DeveloperPlatform.PrepareUserOperationSimulationInput.Network,
            calls: [Coinbase.DeveloperPlatform.EvmCall],
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            paymasterContext: JSON?,
            dataSuffix: String?
        ) {
            self.operation = operation
            self.address = address
            self.network = network
            self.calls = calls
            self.paymasterUrl = paymasterUrl
            self.paymasterContext = paymasterContext
            self.dataSuffix = dataSuffix
        }
    }
}

extension Coinbase.DeveloperPlatform.PrepareUserOperationSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.PrepareUserOperationSimulationInput.Network {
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

extension Coinbase.DeveloperPlatform.PrepareUserOperationSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prepareUserOperation
    }
}

extension Coinbase.DeveloperPlatform.PrepareUserOperationSimulationInput {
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
