public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEndUserEvmSwapSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.CreateEndUserEvmSwapSimulationInput.Operation
        @Named("userId")
        public var userId: String
        public var taker: String
        public var network: Coinbase.DeveloperPlatform.CreateEndUserEvmSwapSimulationInput.Network
        @Named("fromToken")
        public var fromToken: String
        @Named("toToken")
        public var toToken: String
        @Named("fromAmount")
        public var fromAmount: String
        @Named("slippageBps")
        public var slippageBps: Int64?
        @Named("useCdpPaymaster")
        public var useCdpPaymaster: Bool?
        @Named("paymasterUrl")
        public var paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            userId: String,
            taker: String,
            network: Coinbase.DeveloperPlatform.CreateEndUserEvmSwapSimulationInput.Network,
            fromToken: String,
            toToken: String,
            fromAmount: String,
            slippageBps: Int64? = nil,
            useCdpPaymaster: Bool? = nil,
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.userId = userId
            self.taker = taker
            self.network = network
            self.fromToken = fromToken
            self.toToken = toToken
            self.fromAmount = fromAmount
            self.slippageBps = slippageBps
            self.useCdpPaymaster = useCdpPaymaster
            self.paymasterUrl = paymasterUrl
            self.operation = .createEndUserEvmSwap
        }

        private init(
            operation: Coinbase.DeveloperPlatform.CreateEndUserEvmSwapSimulationInput.Operation,
            userId: String,
            taker: String,
            network: Coinbase.DeveloperPlatform.CreateEndUserEvmSwapSimulationInput.Network,
            fromToken: String,
            toToken: String,
            fromAmount: String,
            slippageBps: Int64?,
            useCdpPaymaster: Bool?,
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        ) {
            self.operation = operation
            self.userId = userId
            self.taker = taker
            self.network = network
            self.fromToken = fromToken
            self.toToken = toToken
            self.fromAmount = fromAmount
            self.slippageBps = slippageBps
            self.useCdpPaymaster = useCdpPaymaster
            self.paymasterUrl = paymasterUrl
        }
    }
}

extension Coinbase.DeveloperPlatform.CreateEndUserEvmSwapSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.CreateEndUserEvmSwapSimulationInput.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "ethereum": .ethereum
            case "arbitrum": .arbitrum
            case "optimism": .optimism
            case "polygon": .polygon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base: "base"
        case .ethereum: "ethereum"
        case .arbitrum: "arbitrum"
        case .optimism: "optimism"
        case .polygon: "polygon"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.CreateEndUserEvmSwapSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createEndUserEvmSwap
    }
}

extension Coinbase.DeveloperPlatform.CreateEndUserEvmSwapSimulationInput {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case ethereum
        case arbitrum
        case optimism
        case polygon
        case other(String)
    }
}
