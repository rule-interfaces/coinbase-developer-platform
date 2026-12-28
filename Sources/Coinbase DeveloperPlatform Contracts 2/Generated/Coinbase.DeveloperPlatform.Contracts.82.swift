public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Challenges: Challenges.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.OnrampMobileChallenge
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/onramp/mobile/sessions/challenges"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("purchaseCurrency")
        public var purchaseCurrency: String
        @Named("destinationNetwork")
        public var destinationNetwork: String
        @Named("destinationAddress")
        public var destinationAddress: String
        @Named("redirectUrl")
        public var redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("paymentAmount")
        public var paymentAmount: String?
        @Named("purchaseAmount")
        public var purchaseAmount: String?
        @Named("paymentCurrency")
        public var paymentCurrency: String?
        @Named("paymentMethod")
        public var paymentMethod: CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges.Request.Create.PaymentMethod?
        public var country: String?
        public var subdivision: String?
        @Named("clientIp")
        public var clientIp: String?
        @Named("partnerUserRef")
        public var partnerUserRef: String?

        public init(
            purchaseCurrency: String,
            destinationNetwork: String,
            destinationAddress: String,
            redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            paymentAmount: String? = nil,
            purchaseAmount: String? = nil,
            paymentCurrency: String? = nil,
            paymentMethod: CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges.Request.Create.PaymentMethod? = nil,
            country: String? = nil,
            subdivision: String? = nil,
            clientIp: String? = nil,
            partnerUserRef: String? = nil
        ) {
            self.purchaseCurrency = purchaseCurrency
            self.destinationNetwork = destinationNetwork
            self.destinationAddress = destinationAddress
            self.redirectUrl = redirectUrl
            self.paymentAmount = paymentAmount
            self.purchaseAmount = purchaseAmount
            self.paymentCurrency = paymentCurrency
            self.paymentMethod = paymentMethod
            self.country = country
            self.subdivision = subdivision
            self.clientIp = clientIp
            self.partnerUserRef = partnerUserRef
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges.Request.Create.PaymentMethod {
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

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges.Request.Create {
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
