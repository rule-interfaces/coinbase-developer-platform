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

extension CoinbaseDeveloperPlatformContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentMethods: PaymentMethods.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: CoinbaseDeveloperPlatformContracts3.PaymentMethods.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts3.PaymentMethods.Reply.List
            func get(paymentMethodId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.PaymentMethodsPaymentMethod
        }
    }
}

extension CoinbaseDeveloperPlatformContracts3.PaymentMethods: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts3.PaymentMethods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/payment-methods"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts3.PaymentMethods.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts3.PaymentMethods.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/payment-methods"
        \.paymentMethodId
    }
}

extension CoinbaseDeveloperPlatformContracts3.PaymentMethods {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts3.PaymentMethods.Request {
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

extension CoinbaseDeveloperPlatformContracts3.PaymentMethods {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts3.PaymentMethods.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethods")
        public var paymentMethods: [Coinbase.DeveloperPlatform.PaymentMethodsPaymentMethod]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(paymentMethods: [Coinbase.DeveloperPlatform.PaymentMethodsPaymentMethod], nextPageToken: String? = nil) {
            self.paymentMethods = paymentMethods
            self.nextPageToken = nextPageToken
        }
    }
}
