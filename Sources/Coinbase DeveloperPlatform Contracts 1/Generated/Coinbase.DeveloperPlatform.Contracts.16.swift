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

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refunds: Refunds.Interface, Sendable {
        public protocol Interface {
            func list(
                paymentSessionId: String,
                _ query: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Reply.List
            func create(
                paymentSessionId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Refund
            func get(paymentSessionId: String, refundId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Refund
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/payment-sessions"
        \.paymentSessionId
        "refunds"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/payment-sessions"
        \.paymentSessionId
        "refunds"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/payment-sessions"
        \.paymentSessionId
        "refunds"
        \.refundId
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request {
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

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var source: Coinbase.DeveloperPlatform.RefundSource
        public var amount: String?
        public var reason: String?
        public var metadata: [String: String]?
        @Named("externalReferenceId")
        public var externalReferenceId: String?
        @Named("customerDisplay")
        public var customerDisplay: Coinbase.DeveloperPlatform.OperationCustomerDisplay?

        public init(
            source: Coinbase.DeveloperPlatform.RefundSource,
            amount: String? = nil,
            reason: String? = nil,
            metadata: [String: String]? = nil,
            externalReferenceId: String? = nil,
            customerDisplay: Coinbase.DeveloperPlatform.OperationCustomerDisplay? = nil
        ) {
            self.source = source
            self.amount = amount
            self.reason = reason
            self.metadata = metadata
            self.externalReferenceId = externalReferenceId
            self.customerDisplay = customerDisplay
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var refunds: [Coinbase.DeveloperPlatform.Refund]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(refunds: [Coinbase.DeveloperPlatform.Refund], nextPageToken: String? = nil) {
            self.refunds = refunds
            self.nextPageToken = nextPageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}
