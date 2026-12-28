public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Onramp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Reply.Create
            func get(orderId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Reply.Get
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Orders: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/onramp/orders"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/onramp/orders"
        \.orderId
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Orders {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xOnrampPartnerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(xOnrampPartnerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.xOnrampPartnerId = xOnrampPartnerId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("destinationAddress")
        public var destinationAddress: String
        @Named("destinationNetwork")
        public var destinationNetwork: String
        @Named("partnerUserRef")
        public var partnerUserRef: String
        @Named("paymentCurrency")
        public var paymentCurrency: String
        @Named("paymentMethod")
        public var paymentMethod: CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.Create.PaymentMethod
        @Named("purchaseCurrency")
        public var purchaseCurrency: String
        @Named("agreementAcceptedAt")
        public var agreementAcceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: String?
        @Named("isQuote")
        public var isQuote: Bool?
        @Named("partnerOrderRef")
        public var partnerOrderRef: String?
        @Named("paymentAmount")
        public var paymentAmount: String?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("phoneNumberVerifiedAt")
        public var phoneNumberVerifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("smsVerificationId")
        public var smsVerificationId: String?
        @Named("emailVerificationId")
        public var emailVerificationId: String?
        @Named("purchaseAmount")
        public var purchaseAmount: String?
        @Named("clientIp")
        public var clientIp: String?
        public var domain: String?
        public var locale: String?
        @Named("userAuthToken")
        public var userAuthToken: String?

        public init(
            destinationAddress: String,
            destinationNetwork: String,
            partnerUserRef: String,
            paymentCurrency: String,
            paymentMethod: CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.Create.PaymentMethod,
            purchaseCurrency: String,
            agreementAcceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            email: String? = nil,
            isQuote: Bool? = nil,
            partnerOrderRef: String? = nil,
            paymentAmount: String? = nil,
            phoneNumber: String? = nil,
            phoneNumberVerifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            smsVerificationId: String? = nil,
            emailVerificationId: String? = nil,
            purchaseAmount: String? = nil,
            clientIp: String? = nil,
            domain: String? = nil,
            locale: String? = nil,
            userAuthToken: String? = nil
        ) {
            self.destinationAddress = destinationAddress
            self.destinationNetwork = destinationNetwork
            self.partnerUserRef = partnerUserRef
            self.paymentCurrency = paymentCurrency
            self.paymentMethod = paymentMethod
            self.purchaseCurrency = purchaseCurrency
            self.agreementAcceptedAt = agreementAcceptedAt
            self.email = email
            self.isQuote = isQuote
            self.partnerOrderRef = partnerOrderRef
            self.paymentAmount = paymentAmount
            self.phoneNumber = phoneNumber
            self.phoneNumberVerifiedAt = phoneNumberVerifiedAt
            self.smsVerificationId = smsVerificationId
            self.emailVerificationId = emailVerificationId
            self.purchaseAmount = purchaseAmount
            self.clientIp = clientIp
            self.domain = domain
            self.locale = locale
            self.userAuthToken = userAuthToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Orders {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var order: Coinbase.DeveloperPlatform.OnrampOrder
        @Named("paymentLink")
        public var paymentLink: Coinbase.DeveloperPlatform.OnrampPaymentLink?
        @Named("userAuthToken")
        public var userAuthToken: String?

        public init(order: Coinbase.DeveloperPlatform.OnrampOrder, paymentLink: Coinbase.DeveloperPlatform.OnrampPaymentLink? = nil, userAuthToken: String? = nil) {
            self.order = order
            self.paymentLink = paymentLink
            self.userAuthToken = userAuthToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var order: Coinbase.DeveloperPlatform.OnrampOrder

        public init(order: Coinbase.DeveloperPlatform.OnrampOrder) {
            self.order = order
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.CreateHeaders {
    public static var names: [String] { ["X-Onramp-Partner-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xOnrampPartnerId: values.xOnrampPartnerId)
    }

    public var values: Values { .init(xOnrampPartnerId: xOnrampPartnerId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Onramp-Partner-Id")
        public var xOnrampPartnerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(xOnrampPartnerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.xOnrampPartnerId = xOnrampPartnerId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.Create.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GUEST_CHECKOUT_APPLE_PAY": .guestCheckoutApplePay
            case "GUEST_CHECKOUT_GOOGLE_PAY": .guestCheckoutGooglePay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .guestCheckoutApplePay: "GUEST_CHECKOUT_APPLE_PAY"
        case .guestCheckoutGooglePay: "GUEST_CHECKOUT_GOOGLE_PAY"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.Create {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case guestCheckoutApplePay
        case guestCheckoutGooglePay
        case other(String)
    }
}
