public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookDeliveryAttempt: Hashable, Sendable, JSON.Coded {
        public var result: Coinbase.DeveloperPlatform.WebhookDeliveryAttempt.Result
        @Named("attemptedAt")
        public var attemptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("attemptNumber")
        public var attemptNumber: Int32
        @Named("errorMessage")
        public var errorMessage: String?
        @Named("statusCode")
        public var statusCode: Int32?
        @Named("requestHeaders")
        public var requestHeaders: [Coinbase.DeveloperPlatform.WebhookDeliveryAttempt.RequestHeaders]?
        @Named("targetUrl")
        public var targetUrl: String?

        public init(
            result: Coinbase.DeveloperPlatform.WebhookDeliveryAttempt.Result,
            attemptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            attemptNumber: Int32,
            errorMessage: String? = nil,
            statusCode: Int32? = nil,
            requestHeaders: [Coinbase.DeveloperPlatform.WebhookDeliveryAttempt.RequestHeaders]? = nil,
            targetUrl: String? = nil
        ) {
            self.result = result
            self.attemptedAt = attemptedAt
            self.attemptNumber = attemptNumber
            self.errorMessage = errorMessage
            self.statusCode = statusCode
            self.requestHeaders = requestHeaders
            self.targetUrl = targetUrl
        }
    }
}

extension Coinbase.DeveloperPlatform.WebhookDeliveryAttempt.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "retryable_failure": .retryableFailure
            case "permanent_failure": .permanentFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .retryableFailure: "retryable_failure"
        case .permanentFailure: "permanent_failure"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.WebhookDeliveryAttempt {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case retryableFailure
        case permanentFailure
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.WebhookDeliveryAttempt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestHeaders: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}
