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

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Options: Options.Interface, Sendable {
        public protocol Interface {
            func get(
                paymentSessionId: String,
                _ query: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options.Request.GetQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WalletAuthorizationOptionsResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/payment-sessions"
        \.paymentSessionId
        "authorizations/wallet/options"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options.Request.GetQuery.self).minimum(1, "addresses") { $0.addresses.elements.count }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var addresses: Coinbase.DeveloperPlatform.Joined<String>
        public var network: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options.Request.GetQuery.Network?
        public var asset: String?

        public init(
            addresses: Coinbase.DeveloperPlatform.Joined<String>,
            network: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options.Request.GetQuery.Network? = nil,
            asset: String? = nil
        ) {
            self.addresses = addresses
            self.network = network
            self.asset = asset
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options.Request.GetQuery.Network {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options.Request.GetQuery {
    public enum Network: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case arbitrum
        case arbitrumSepolia = "arbitrum-sepolia"
        case avalanche
        case base
        case baseSepolia = "base-sepolia"
        case ethereum
        case ethereumSepolia = "ethereum-sepolia"
        case optimism
        case optimismSepolia = "optimism-sepolia"
        case polygon
        case polygonAmoy = "polygon-amoy"
        case solana
        case solanaDevnet = "solana-devnet"
    }
}
