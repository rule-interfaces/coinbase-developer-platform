public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revocation: Hashable, Sendable, JSON.Coded {
        @Named("revocationId")
        public var revocationId: String
        @Named("mandateId")
        public var mandateId: String
        public var status: Coinbase.DeveloperPlatform.Revocation.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("onchainTransactions")
        public var onchainTransactions: [Coinbase.DeveloperPlatform.OnchainTransaction]?
        public var error: Coinbase.DeveloperPlatform.PaymentError?
        public var metadata: [String: String]?

        public init(
            revocationId: String,
            mandateId: String,
            status: Coinbase.DeveloperPlatform.Revocation.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            onchainTransactions: [Coinbase.DeveloperPlatform.OnchainTransaction]? = nil,
            error: Coinbase.DeveloperPlatform.PaymentError? = nil,
            metadata: [String: String]? = nil
        ) {
            self.revocationId = revocationId
            self.mandateId = mandateId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.onchainTransactions = onchainTransactions
            self.error = error
            self.metadata = metadata
        }
    }
}

extension Coinbase.DeveloperPlatform.Revocation.Status {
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

extension Coinbase.DeveloperPlatform.Revocation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case succeeded
        case failed
        case other(String)
    }
}
