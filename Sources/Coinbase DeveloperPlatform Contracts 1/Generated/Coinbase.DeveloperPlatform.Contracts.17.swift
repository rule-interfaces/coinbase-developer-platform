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

extension CoinbaseDeveloperPlatformContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentSessions: PaymentSessions.Interface, Sendable {
        public protocol Interface {
            var authorizations: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations { get }
            var captures: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Captures { get }
            var voids: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Voids { get }
            var refunds: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds { get }
            func list(
                _ query: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.PaymentSessions.Reply.List
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.PaymentSession
            func get(paymentSessionId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.PaymentSession
            func cancel(
                paymentSessionId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.CancelHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.Cancel
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.PaymentSession
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/payment-sessions"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/payment-sessions"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/payment-sessions"
        \.paymentSessionId
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/payment-sessions"
        \.paymentSessionId
        "cancel"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.CancelHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.Cancel.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var asset: String
        public var target: Coinbase.DeveloperPlatform.PaymentSessionTarget
        public var expiries: Coinbase.DeveloperPlatform.PaymentExpiries?
        public var redirect: Coinbase.DeveloperPlatform.PaymentRedirect?
        @Named("autoCapture")
        public var autoCapture: Bool?
        @Named("externalReferenceId")
        public var externalReferenceId: String?
        @Named("customerDisplay")
        public var customerDisplay: Coinbase.DeveloperPlatform.CustomerDisplay?
        public var metadata: [String: String]?
        public var compliance: Coinbase.DeveloperPlatform.PaymentSessionCompliance?

        public init(
            amount: String,
            asset: String,
            target: Coinbase.DeveloperPlatform.PaymentSessionTarget,
            expiries: Coinbase.DeveloperPlatform.PaymentExpiries? = nil,
            redirect: Coinbase.DeveloperPlatform.PaymentRedirect? = nil,
            autoCapture: Bool? = nil,
            externalReferenceId: String? = nil,
            customerDisplay: Coinbase.DeveloperPlatform.CustomerDisplay? = nil,
            metadata: [String: String]? = nil,
            compliance: Coinbase.DeveloperPlatform.PaymentSessionCompliance? = nil
        ) {
            self.amount = amount
            self.asset = asset
            self.target = target
            self.expiries = expiries
            self.redirect = redirect
            self.autoCapture = autoCapture
            self.externalReferenceId = externalReferenceId
            self.customerDisplay = customerDisplay
            self.metadata = metadata
            self.compliance = compliance
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        @Named("cancellationReason")
        public var cancellationReason: String?

        public init(cancellationReason: String? = nil) {
            self.cancellationReason = cancellationReason
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("paymentSessions")
        public var paymentSessions: [Coinbase.DeveloperPlatform.PaymentSession]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(paymentSessions: [Coinbase.DeveloperPlatform.PaymentSession], nextPageToken: String? = nil) {
            self.paymentSessions = paymentSessions
            self.nextPageToken = nextPageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.CancelHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.CancelHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}
