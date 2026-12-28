public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refund: Hashable, Sendable, JSON.Coded {
        @Named("refundId")
        public var refundId: String?
        @Named("paymentSessionId")
        public var paymentSessionId: String?
        public var source: Coinbase.DeveloperPlatform.RefundSource?
        public var status: Coinbase.DeveloperPlatform.Refund.Status?
        public var amount: String?
        public var reason: String?
        public var error: Coinbase.DeveloperPlatform.PaymentError?
        public var metadata: [String: String]?
        @Named("externalReferenceId")
        public var externalReferenceId: String?
        @Named("customerDisplay")
        public var customerDisplay: Coinbase.DeveloperPlatform.OperationCustomerDisplay?
        @Named("onchainTransactions")
        public var onchainTransactions: [Coinbase.DeveloperPlatform.OnchainTransaction]?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            refundId: String? = nil,
            paymentSessionId: String? = nil,
            source: Coinbase.DeveloperPlatform.RefundSource? = nil,
            status: Coinbase.DeveloperPlatform.Refund.Status? = nil,
            amount: String? = nil,
            reason: String? = nil,
            error: Coinbase.DeveloperPlatform.PaymentError? = nil,
            metadata: [String: String]? = nil,
            externalReferenceId: String? = nil,
            customerDisplay: Coinbase.DeveloperPlatform.OperationCustomerDisplay? = nil,
            onchainTransactions: [Coinbase.DeveloperPlatform.OnchainTransaction]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.refundId = refundId
            self.paymentSessionId = paymentSessionId
            self.source = source
            self.status = status
            self.amount = amount
            self.reason = reason
            self.error = error
            self.metadata = metadata
            self.externalReferenceId = externalReferenceId
            self.customerDisplay = customerDisplay
            self.onchainTransactions = onchainTransactions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Coinbase.DeveloperPlatform.Refund.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "succeeded": .succeeded
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.Refund {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case succeeded
        case failed
        case other(String)
    }
}
