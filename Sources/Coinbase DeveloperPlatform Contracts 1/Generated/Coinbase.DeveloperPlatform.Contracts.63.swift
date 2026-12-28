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

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct X402Payment: X402Payment.Interface, Sendable {
        public protocol Interface {
            func create(
                userId: String,
                _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.CreateQuery,
                _ headers: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Reply.Create
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/embedded-wallet-api/end-users"
        \.userId
        "solana/sign/x402-payment"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.CreateQuery.self)
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("projectID")
        public var projectId: String?

        public init(projectId: String? = nil) {
            self.projectId = projectId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?
        public var xDeveloperAuth: String?

        public init(xIdempotencyKey: String? = nil, xDeveloperAuth: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
            self.xDeveloperAuth = xDeveloperAuth
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("paymentRequired")
        public var paymentRequired: Coinbase.DeveloperPlatform.X402PaymentRequired
        @Named("acceptsIndex")
        public var acceptsIndex: Int64
        public var address: String
        @Named("walletSecretId")
        public var walletSecretId: String?

        public init(paymentRequired: Coinbase.DeveloperPlatform.X402PaymentRequired, acceptsIndex: Int64, address: String, walletSecretId: String? = nil) {
            self.paymentRequired = paymentRequired
            self.acceptsIndex = acceptsIndex
            self.address = address
            self.walletSecretId = walletSecretId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("paymentPayload")
        public var paymentPayload: Coinbase.DeveloperPlatform.X402PaymentPayload

        public init(paymentPayload: Coinbase.DeveloperPlatform.X402PaymentPayload) {
            self.paymentPayload = paymentPayload
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key", "X-Developer-Auth"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey, xDeveloperAuth: values.xDeveloperAuth)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey, xDeveloperAuth: xDeveloperAuth) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?
        @Named("X-Developer-Auth")
        public var xDeveloperAuth: String?

        public init(xIdempotencyKey: String? = nil, xDeveloperAuth: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
            self.xDeveloperAuth = xDeveloperAuth
        }
    }
}
