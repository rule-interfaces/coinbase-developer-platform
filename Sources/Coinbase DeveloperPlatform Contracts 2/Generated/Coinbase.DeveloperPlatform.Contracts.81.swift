public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Form
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Onramp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Reply.Create
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Sessions: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/onramp/sessions"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Sessions {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xOnrampPartnerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(xOnrampPartnerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.xOnrampPartnerId = xOnrampPartnerId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("purchaseCurrency")
        public var purchaseCurrency: String
        @Named("destinationNetwork")
        public var destinationNetwork: String
        @Named("destinationAddress")
        public var destinationAddress: String
        @Named("paymentAmount")
        public var paymentAmount: String?
        @Named("purchaseAmount")
        public var purchaseAmount: String?
        @Named("paymentCurrency")
        public var paymentCurrency: String?
        @Named("paymentMethod")
        public var paymentMethod: CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.Create.PaymentMethod?
        public var country: String?
        public var subdivision: String?
        @Named("redirectUrl")
        public var redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("clientIp")
        public var clientIp: String?
        @Named("partnerUserRef")
        public var partnerUserRef: String?

        public init(
            purchaseCurrency: String,
            destinationNetwork: String,
            destinationAddress: String,
            paymentAmount: String? = nil,
            purchaseAmount: String? = nil,
            paymentCurrency: String? = nil,
            paymentMethod: CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.Create.PaymentMethod? = nil,
            country: String? = nil,
            subdivision: String? = nil,
            redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            clientIp: String? = nil,
            partnerUserRef: String? = nil
        ) {
            self.purchaseCurrency = purchaseCurrency
            self.destinationNetwork = destinationNetwork
            self.destinationAddress = destinationAddress
            self.paymentAmount = paymentAmount
            self.purchaseAmount = purchaseAmount
            self.paymentCurrency = paymentCurrency
            self.paymentMethod = paymentMethod
            self.country = country
            self.subdivision = subdivision
            self.redirectUrl = redirectUrl
            self.clientIp = clientIp
            self.partnerUserRef = partnerUserRef
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Sessions {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var session: Coinbase.DeveloperPlatform.OnrampSession
        public var quote: Coinbase.DeveloperPlatform.OnrampQuote?

        public init(session: Coinbase.DeveloperPlatform.OnrampSession, quote: Coinbase.DeveloperPlatform.OnrampQuote? = nil) {
            self.session = session
            self.quote = quote
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.CreateHeaders {
    public static var names: [String] { ["X-Onramp-Partner-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xOnrampPartnerId: values.xOnrampPartnerId)
    }

    public var values: Values { .init(xOnrampPartnerId: xOnrampPartnerId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Onramp-Partner-Id")
        public var xOnrampPartnerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(xOnrampPartnerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.xOnrampPartnerId = xOnrampPartnerId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.Create.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD": .card
            case "ACH": .ach
            case "APPLE_PAY": .applePay
            case "GOOGLE_PAY": .googlePay
            case "PAYPAL": .paypal
            case "FIAT_WALLET": .fiatWallet
            case "CRYPTO_WALLET": .cryptoWallet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "CARD"
        case .ach: "ACH"
        case .applePay: "APPLE_PAY"
        case .googlePay: "GOOGLE_PAY"
        case .paypal: "PAYPAL"
        case .fiatWallet: "FIAT_WALLET"
        case .cryptoWallet: "CRYPTO_WALLET"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.Create {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case ach
        case applePay
        case googlePay
        case paypal
        case fiatWallet
        case cryptoWallet
        case other(String)
    }
}
