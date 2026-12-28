public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Approval: Hashable, Sendable, JSON.Coded {
        @Named("approvalId")
        public var approvalId: String
        public var status: Coinbase.DeveloperPlatform.Approval.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var source: Coinbase.DeveloperPlatform.MandateSourceWallet?
        @Named("onchainTransactions")
        public var onchainTransactions: [Coinbase.DeveloperPlatform.OnchainTransaction]?
        public var error: Coinbase.DeveloperPlatform.PaymentError?
        public var metadata: [String: String]?

        public init(
            approvalId: String,
            status: Coinbase.DeveloperPlatform.Approval.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            source: Coinbase.DeveloperPlatform.MandateSourceWallet? = nil,
            onchainTransactions: [Coinbase.DeveloperPlatform.OnchainTransaction]? = nil,
            error: Coinbase.DeveloperPlatform.PaymentError? = nil,
            metadata: [String: String]? = nil
        ) {
            self.approvalId = approvalId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.source = source
            self.onchainTransactions = onchainTransactions
            self.error = error
            self.metadata = metadata
        }
    }
}

extension Coinbase.DeveloperPlatform.Approval.Status {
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

extension Coinbase.DeveloperPlatform.Approval {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case succeeded
        case failed
        case other(String)
    }
}
