import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct X402: X402.Interface, Sendable {
        public protocol Interface {
            func create(
                paymentSessionId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Request.CreateHeaders
            ) async throws(Coinbase.DeveloperPlatform.Failure)
                -> HTTP.Reply.Message<CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Reply.CreateHeaders, Coinbase.DeveloperPlatform.Authorization>
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/payment-sessions"
        \.paymentSessionId
        "authorizations/x402"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Request.CreateHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Coinbase.DeveloperPlatform.Authorization.Codec>
            >,
            Coinbase.DeveloperPlatform.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Coinbase.DeveloperPlatform.Authorization.coder)
            ),
            or: Coinbase.DeveloperPlatform.Failure.refusal
        )
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402 {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var paymentSignature: String?
        public var xExternalReferenceId: String?
        public var xCustomerDisplayReferenceCode: String?
        public var xIdempotencyKey: String?

        public init(paymentSignature: String? = nil, xExternalReferenceId: String? = nil, xCustomerDisplayReferenceCode: String? = nil, xIdempotencyKey: String? = nil) {
            self.paymentSignature = paymentSignature
            self.xExternalReferenceId = xExternalReferenceId
            self.xCustomerDisplayReferenceCode = xCustomerDisplayReferenceCode
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402 {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var paymentResponse: String?

        public init(paymentResponse: String? = nil) {
            self.paymentResponse = paymentResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Request.CreateHeaders {
    public static var names: [String] { ["PAYMENT-SIGNATURE", "X-External-Reference-Id", "X-Customer-Display-Reference-Code", "X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            paymentSignature: values.paymentSignature,
            xExternalReferenceId: values.xExternalReferenceId,
            xCustomerDisplayReferenceCode: values.xCustomerDisplayReferenceCode,
            xIdempotencyKey: values.xIdempotencyKey
        )
    }

    public var values: Values {
        .init(paymentSignature: paymentSignature, xExternalReferenceId: xExternalReferenceId, xCustomerDisplayReferenceCode: xCustomerDisplayReferenceCode, xIdempotencyKey: xIdempotencyKey)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("PAYMENT-SIGNATURE")
        public var paymentSignature: String?
        @Named("X-External-Reference-Id")
        public var xExternalReferenceId: String?
        @Named("X-Customer-Display-Reference-Code")
        public var xCustomerDisplayReferenceCode: String?
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(paymentSignature: String? = nil, xExternalReferenceId: String? = nil, xCustomerDisplayReferenceCode: String? = nil, xIdempotencyKey: String? = nil) {
            self.paymentSignature = paymentSignature
            self.xExternalReferenceId = xExternalReferenceId
            self.xCustomerDisplayReferenceCode = xCustomerDisplayReferenceCode
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Reply.CreateHeaders {
    public static var names: [String] { ["PAYMENT-RESPONSE"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(paymentResponse: values.paymentResponse)
    }

    public var values: Values { .init(paymentResponse: paymentResponse) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Reply.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("PAYMENT-RESPONSE")
        public var paymentResponse: String?

        public init(paymentResponse: String? = nil) {
            self.paymentResponse = paymentResponse
        }
    }
}
