import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quote: Quote.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote.Request.GetQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.GetSwapPriceResponseWrapper
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/evm/swaps/quote"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote.Request.GetQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var network: CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote.Request.GetQuery.Network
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
            network: CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote.Request.GetQuery.Network,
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

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote.Request.GetQuery.Network {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote.Request.GetQuery {
    public enum Network: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case base
        case ethereum
        case arbitrum
        case optimism
        case polygon
    }
}
