public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transfer: Hashable, Sendable, JSON.Coded {
        public var source: Coinbase.DeveloperPlatform.TransferSource
        public var target: Coinbase.DeveloperPlatform.TransferTarget
        @Named("transferId")
        public var transferId: String?
        public var status: Coinbase.DeveloperPlatform.Transfer.Status?
        @Named("sourceAmount")
        public var sourceAmount: String?
        @Named("sourceAsset")
        public var sourceAsset: String?
        @Named("targetAmount")
        public var targetAmount: String?
        @Named("targetAsset")
        public var targetAsset: String?
        @Named("exchangeRate")
        public var exchangeRate: Coinbase.DeveloperPlatform.TransferExchangeRate?
        public var fees: [Coinbase.DeveloperPlatform.TransferFee]?
        public var estimate: Coinbase.DeveloperPlatform.TransferEstimate?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("failureReason")
        public var failureReason: String?
        @Named("failureDetails")
        public var failureDetails: Coinbase.DeveloperPlatform.TransferFailureDetails?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("executedAt")
        public var executedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: [String: String]?
        public var details: Coinbase.DeveloperPlatform.TransferDetails?

        public init(
            source: Coinbase.DeveloperPlatform.TransferSource,
            target: Coinbase.DeveloperPlatform.TransferTarget,
            transferId: String? = nil,
            status: Coinbase.DeveloperPlatform.Transfer.Status? = nil,
            sourceAmount: String? = nil,
            sourceAsset: String? = nil,
            targetAmount: String? = nil,
            targetAsset: String? = nil,
            exchangeRate: Coinbase.DeveloperPlatform.TransferExchangeRate? = nil,
            fees: [Coinbase.DeveloperPlatform.TransferFee]? = nil,
            estimate: Coinbase.DeveloperPlatform.TransferEstimate? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            failureReason: String? = nil,
            failureDetails: Coinbase.DeveloperPlatform.TransferFailureDetails? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            executedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: [String: String]? = nil,
            details: Coinbase.DeveloperPlatform.TransferDetails? = nil
        ) {
            self.source = source
            self.target = target
            self.transferId = transferId
            self.status = status
            self.sourceAmount = sourceAmount
            self.sourceAsset = sourceAsset
            self.targetAmount = targetAmount
            self.targetAsset = targetAsset
            self.exchangeRate = exchangeRate
            self.fees = fees
            self.estimate = estimate
            self.completedAt = completedAt
            self.failureReason = failureReason
            self.failureDetails = failureDetails
            self.expiresAt = expiresAt
            self.executedAt = executedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.details = details
        }
    }
}

extension Coinbase.DeveloperPlatform.Transfer.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "quoted": .quoted
            case "processing": .processing
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .quoted: "quoted"
        case .processing: "processing"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.Transfer {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case quoted
        case processing
        case completed
        case failed
        case other(String)
    }
}
