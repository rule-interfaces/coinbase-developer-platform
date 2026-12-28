public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwiftPaymentMethod: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethodId")
        public var paymentMethodId: String
        public var active: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("paymentRail")
        public let paymentRail: Coinbase.DeveloperPlatform.SwiftPaymentMethod.PaymentRail
        public var swift: Coinbase.DeveloperPlatform.SwiftDetails

        public init(
            paymentMethodId: String,
            active: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            swift: Coinbase.DeveloperPlatform.SwiftDetails
        ) {
            self.paymentMethodId = paymentMethodId
            self.active = active
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.swift = swift
            self.paymentRail = .swift
        }

        private init(
            paymentMethodId: String,
            active: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            paymentRail: Coinbase.DeveloperPlatform.SwiftPaymentMethod.PaymentRail,
            swift: Coinbase.DeveloperPlatform.SwiftDetails
        ) {
            self.paymentMethodId = paymentMethodId
            self.active = active
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.paymentRail = paymentRail
            self.swift = swift
        }
    }
}

extension Coinbase.DeveloperPlatform.SwiftPaymentMethod.PaymentRail {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SwiftPaymentMethod {
    public enum PaymentRail: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case swift
    }
}
