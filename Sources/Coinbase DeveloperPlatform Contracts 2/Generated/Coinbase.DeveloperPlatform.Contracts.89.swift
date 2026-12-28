import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Onramp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limits: Limits.Interface, Sendable {
        public protocol Interface {
            var upgrade: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade { get }
            func create(
                _ request: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Reply.Create
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/onramp/limits"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethodType")
        public var paymentMethodType: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request.Create.PaymentMethodType
        @Named("userId")
        public var userId: String
        @Named("userIdType")
        public let userIdType: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request.Create.UserIdType

        public init(paymentMethodType: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request.Create.PaymentMethodType, userId: String) {
            self.paymentMethodType = paymentMethodType
            self.userId = userId
            self.userIdType = .phoneNumber
        }

        private init(
            paymentMethodType: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request.Create.PaymentMethodType,
            userId: String,
            userIdType: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request.Create.UserIdType
        ) {
            self.paymentMethodType = paymentMethodType
            self.userId = userId
            self.userIdType = userIdType
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var limits: [Coinbase.DeveloperPlatform.OnrampUserLimit]
        @Named("limitUpgradeOptions")
        public var limitUpgradeOptions: [Coinbase.DeveloperPlatform.OnrampLimitUpgradeOption]?

        public init(limits: [Coinbase.DeveloperPlatform.OnrampUserLimit], limitUpgradeOptions: [Coinbase.DeveloperPlatform.OnrampLimitUpgradeOption]? = nil) {
            self.limits = limits
            self.limitUpgradeOptions = limitUpgradeOptions
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request.Create.PaymentMethodType {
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

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request.Create.UserIdType {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request.Create {
    public enum PaymentMethodType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case guestCheckoutApplePay
        case guestCheckoutGooglePay
        case other(String)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request.Create {
    public enum UserIdType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phoneNumber = "phone_number"
    }
}
