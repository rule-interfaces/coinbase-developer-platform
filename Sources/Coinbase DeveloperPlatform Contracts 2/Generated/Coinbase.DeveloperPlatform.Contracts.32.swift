import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Evm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Swaps: Swaps.Interface, Sendable {
        public protocol Interface {
            var quote: CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote { get }
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.CreateSwapQuoteResponseWrapper
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/swaps"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var network: CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.Create.Network
        @Named("toToken")
        public var toToken: String
        @Named("fromToken")
        public var fromToken: String
        @Named("fromAmount")
        public var fromAmount: String
        public var taker: String
        @Named("signerAddress")
        public var signerAddress: String?
        @Named("gasPrice")
        public var gasPrice: String?
        @Named("slippageBps")
        public var slippageBps: Int64?

        public init(
            network: CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.Create.Network,
            toToken: String,
            fromToken: String,
            fromAmount: String,
            taker: String,
            signerAddress: String? = nil,
            gasPrice: String? = nil,
            slippageBps: Int64? = nil
        ) {
            self.network = network
            self.toToken = toToken
            self.fromToken = fromToken
            self.fromAmount = fromAmount
            self.taker = taker
            self.signerAddress = signerAddress
            self.gasPrice = gasPrice
            self.slippageBps = slippageBps
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.Create.Network {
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

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.Create {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case ethereum
        case arbitrum
        case optimism
        case polygon
        case other(String)
    }
}
