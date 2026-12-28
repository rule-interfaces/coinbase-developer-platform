public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferFailureDetails: Hashable, Sendable, JSON.Coded {
        @Named("failureCode")
        public var failureCode: Coinbase.DeveloperPlatform.TransferFailureDetails.FailureCode
        @Named("failureMessage")
        public var failureMessage: String
        @Named("failureLink")
        public var failureLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(failureCode: Coinbase.DeveloperPlatform.TransferFailureDetails.FailureCode, failureMessage: String, failureLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.failureCode = failureCode
            self.failureMessage = failureMessage
            self.failureLink = failureLink
        }
    }
}

extension Coinbase.DeveloperPlatform.TransferFailureDetails.FailureCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "risk_review_rejected": .riskReviewRejected
            case "insufficient_balance": .insufficientBalance
            case "quote_validation_failed": .quoteValidationFailed
            case "validation_failed": .validationFailed
            case "timeout": .timeout
            case "reversed": .reversed
            case "provider_error": .providerError
            case "internal_error": .internalError
            case "capability_rejected": .capabilityRejected
            case "generic_failure": .genericFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .riskReviewRejected: "risk_review_rejected"
        case .insufficientBalance: "insufficient_balance"
        case .quoteValidationFailed: "quote_validation_failed"
        case .validationFailed: "validation_failed"
        case .timeout: "timeout"
        case .reversed: "reversed"
        case .providerError: "provider_error"
        case .internalError: "internal_error"
        case .capabilityRejected: "capability_rejected"
        case .genericFailure: "generic_failure"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.TransferFailureDetails {
    public enum FailureCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case riskReviewRejected
        case insufficientBalance
        case quoteValidationFailed
        case validationFailed
        case timeout
        case reversed
        case providerError
        case internalError
        case capabilityRejected
        case genericFailure
        case other(String)
    }
}
