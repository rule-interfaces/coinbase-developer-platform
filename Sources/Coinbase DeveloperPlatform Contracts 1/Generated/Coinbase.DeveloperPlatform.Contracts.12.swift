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

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mandate: Mandate.Interface, Sendable {
        public protocol Interface {
            func create(
                paymentSessionId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Authorization
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/payment-sessions"
        \.paymentSessionId
        "authorizations/mandate"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("mandateId")
        public var mandateId: String
        public var metadata: [String: String]?
        @Named("customerDisplay")
        public var customerDisplay: Coinbase.DeveloperPlatform.OperationCustomerDisplay?
        @Named("externalReferenceId")
        public var externalReferenceId: String?

        public init(mandateId: String, metadata: [String: String]? = nil, customerDisplay: Coinbase.DeveloperPlatform.OperationCustomerDisplay? = nil, externalReferenceId: String? = nil) {
            self.mandateId = mandateId
            self.metadata = metadata
            self.customerDisplay = customerDisplay
            self.externalReferenceId = externalReferenceId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}
