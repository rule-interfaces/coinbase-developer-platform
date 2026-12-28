import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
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

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Wallet: Wallet.Interface, Sendable {
        public protocol Interface {
            var options: CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Options { get }
            func create(
                mandateId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Approval
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/mandates"
        \.mandateId
        "approvals/wallet"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("optionId")
        public var optionId: String
        @Named("signedPayloads")
        public var signedPayloads: [Coinbase.DeveloperPlatform.OnchainSignedPayload]
        public var metadata: [String: String]?

        public init(optionId: String, signedPayloads: [Coinbase.DeveloperPlatform.OnchainSignedPayload], metadata: [String: String]? = nil) {
            self.optionId = optionId
            self.signedPayloads = signedPayloads
            self.metadata = metadata
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}
