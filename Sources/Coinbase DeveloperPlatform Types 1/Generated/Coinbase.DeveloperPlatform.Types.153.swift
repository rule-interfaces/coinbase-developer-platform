public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FedwirePaymentMethod: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethodId")
        public var paymentMethodId: String
        public var active: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("paymentRail")
        public let paymentRail: Coinbase.DeveloperPlatform.FedwirePaymentMethod.PaymentRail
        public var fedwire: Coinbase.DeveloperPlatform.FedwireDetails

        public init(
            paymentMethodId: String,
            active: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            fedwire: Coinbase.DeveloperPlatform.FedwireDetails
        ) {
            self.paymentMethodId = paymentMethodId
            self.active = active
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.fedwire = fedwire
            self.paymentRail = .fedwire
        }

        private init(
            paymentMethodId: String,
            active: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            paymentRail: Coinbase.DeveloperPlatform.FedwirePaymentMethod.PaymentRail,
            fedwire: Coinbase.DeveloperPlatform.FedwireDetails
        ) {
            self.paymentMethodId = paymentMethodId
            self.active = active
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.paymentRail = paymentRail
            self.fedwire = fedwire
        }
    }
}

extension Coinbase.DeveloperPlatform.FedwirePaymentMethod.PaymentRail {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.FedwirePaymentMethod {
    public enum PaymentRail: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fedwire
    }
}
