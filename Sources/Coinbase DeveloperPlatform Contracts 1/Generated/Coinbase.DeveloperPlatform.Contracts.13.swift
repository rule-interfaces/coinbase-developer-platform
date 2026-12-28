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
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorizations: Authorizations.Interface, Sendable {
        public protocol Interface {
            var wallet: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet { get }
            var x402: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402 { get }
            var coinbaseValue: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue { get }
            var mandate: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate { get }
            func list(
                paymentSessionId: String,
                _ query: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Reply.List
            func get(paymentSessionId: String, authorizationId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Authorization
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/payment-sessions"
        \.paymentSessionId
        "authorizations"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/payment-sessions"
        \.paymentSessionId
        "authorizations"
        \.authorizationId
    }
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Request {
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

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var authorizations: [Coinbase.DeveloperPlatform.Authorization]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(authorizations: [Coinbase.DeveloperPlatform.Authorization], nextPageToken: String? = nil) {
            self.authorizations = authorizations
            self.nextPageToken = nextPageToken
        }
    }
}
