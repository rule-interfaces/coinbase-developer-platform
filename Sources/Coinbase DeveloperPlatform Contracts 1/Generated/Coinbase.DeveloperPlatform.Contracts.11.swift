public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CoinbaseValue: CoinbaseValue.Interface, Sendable {
        public protocol Interface {
            func create(
                paymentSessionId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Authorization
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/payment-sessions"
        \.paymentSessionId
        "authorizations/coinbase"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cbAuthzId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var xIdempotencyKey: String?

        public init(cbAuthzId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, xIdempotencyKey: String? = nil) {
            self.cbAuthzId = cbAuthzId
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]?
        @Named("customerDisplay")
        public var customerDisplay: Coinbase.DeveloperPlatform.OperationCustomerDisplay?
        @Named("externalReferenceId")
        public var externalReferenceId: String?

        public init(metadata: [String: String]? = nil, customerDisplay: Coinbase.DeveloperPlatform.OperationCustomerDisplay? = nil, externalReferenceId: String? = nil) {
            self.metadata = metadata
            self.customerDisplay = customerDisplay
            self.externalReferenceId = externalReferenceId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Request.CreateHeaders {
    public static var names: [String] { ["cb-authz-id", "X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cbAuthzId: values.cbAuthzId, xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(cbAuthzId: cbAuthzId, xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("cb-authz-id")
        public var cbAuthzId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(cbAuthzId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, xIdempotencyKey: String? = nil) {
            self.cbAuthzId = cbAuthzId
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}
