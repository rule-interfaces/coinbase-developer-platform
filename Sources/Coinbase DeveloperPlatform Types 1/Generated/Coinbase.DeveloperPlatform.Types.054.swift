public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnrampPaymentLink: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("paymentLinkType")
        public var paymentLinkType: Coinbase.DeveloperPlatform.OnrampPaymentLink.PaymentLinkType

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, paymentLinkType: Coinbase.DeveloperPlatform.OnrampPaymentLink.PaymentLinkType) {
            self.url = url
            self.paymentLinkType = paymentLinkType
        }
    }
}

extension Coinbase.DeveloperPlatform.OnrampPaymentLink.PaymentLinkType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAYMENT_LINK_TYPE_APPLE_PAY_BUTTON": .paymentLinkTypeApplePayButton
            case "PAYMENT_LINK_TYPE_GOOGLE_PAY_BUTTON": .paymentLinkTypeGooglePayButton
            case "PAYMENT_LINK_TYPE_EMBEDDED_ORDER": .paymentLinkTypeEmbeddedOrder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paymentLinkTypeApplePayButton: "PAYMENT_LINK_TYPE_APPLE_PAY_BUTTON"
        case .paymentLinkTypeGooglePayButton: "PAYMENT_LINK_TYPE_GOOGLE_PAY_BUTTON"
        case .paymentLinkTypeEmbeddedOrder: "PAYMENT_LINK_TYPE_EMBEDDED_ORDER"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.OnrampPaymentLink {
    public enum PaymentLinkType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paymentLinkTypeApplePayButton
        case paymentLinkTypeGooglePayButton
        case paymentLinkTypeEmbeddedOrder
        case other(String)
    }
}
