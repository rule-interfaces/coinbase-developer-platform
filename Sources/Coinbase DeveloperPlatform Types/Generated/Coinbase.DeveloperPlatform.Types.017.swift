public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disbursement: Hashable, Sendable, JSON.Coded {
        @Named("disbursementId")
        public var disbursementId: String
        public var source: Coinbase.DeveloperPlatform.TransfersAccount
        public var target: Coinbase.DeveloperPlatform.DisbursementTarget
        public var amount: String
        public var asset: String
        public var status: Coinbase.DeveloperPlatform.Disbursement.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var reason: String?
        @Named("externalReferenceId")
        public var externalReferenceId: String?
        @Named("customerDisplay")
        public var customerDisplay: Coinbase.DeveloperPlatform.Disbursement.CustomerDisplay?
        public var metadata: [String: String]?
        public var error: Coinbase.DeveloperPlatform.PaymentError?
        @Named("onchainTransactions")
        public var onchainTransactions: [Coinbase.DeveloperPlatform.OnchainTransaction]?

        public init(
            disbursementId: String,
            source: Coinbase.DeveloperPlatform.TransfersAccount,
            target: Coinbase.DeveloperPlatform.DisbursementTarget,
            amount: String,
            asset: String,
            status: Coinbase.DeveloperPlatform.Disbursement.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            reason: String? = nil,
            externalReferenceId: String? = nil,
            customerDisplay: Coinbase.DeveloperPlatform.Disbursement.CustomerDisplay? = nil,
            metadata: [String: String]? = nil,
            error: Coinbase.DeveloperPlatform.PaymentError? = nil,
            onchainTransactions: [Coinbase.DeveloperPlatform.OnchainTransaction]? = nil
        ) {
            self.disbursementId = disbursementId
            self.source = source
            self.target = target
            self.amount = amount
            self.asset = asset
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.reason = reason
            self.externalReferenceId = externalReferenceId
            self.customerDisplay = customerDisplay
            self.metadata = metadata
            self.error = error
            self.onchainTransactions = onchainTransactions
        }
    }
}

extension Coinbase.DeveloperPlatform.Disbursement.Status {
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

extension Coinbase.DeveloperPlatform.Disbursement {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case succeeded
        case failed
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.Disbursement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerDisplay: Hashable, Sendable, JSON.Coded {
        @Named("referenceCode")
        public var referenceCode: String?
        @Named("merchantName")
        public var merchantName: String?

        public init(referenceCode: String? = nil, merchantName: String? = nil) {
            self.referenceCode = referenceCode
            self.merchantName = merchantName
        }
    }
}
