public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaPaymentMethod: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethodId")
        public var paymentMethodId: String
        public var active: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("paymentRail")
        public let paymentRail: Coinbase.DeveloperPlatform.SepaPaymentMethod.PaymentRail
        public var sepa: Coinbase.DeveloperPlatform.SepaDetails

        public init(
            paymentMethodId: String,
            active: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sepa: Coinbase.DeveloperPlatform.SepaDetails
        ) {
            self.paymentMethodId = paymentMethodId
            self.active = active
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.sepa = sepa
            self.paymentRail = .sepa
        }

        private init(
            paymentMethodId: String,
            active: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            paymentRail: Coinbase.DeveloperPlatform.SepaPaymentMethod.PaymentRail,
            sepa: Coinbase.DeveloperPlatform.SepaDetails
        ) {
            self.paymentMethodId = paymentMethodId
            self.active = active
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.paymentRail = paymentRail
            self.sepa = sepa
        }
    }
}

extension Coinbase.DeveloperPlatform.SepaPaymentMethod.PaymentRail {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SepaPaymentMethod {
    public enum PaymentRail: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sepa
    }
}
