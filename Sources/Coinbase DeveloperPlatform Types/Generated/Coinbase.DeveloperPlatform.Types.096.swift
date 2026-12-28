public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEventResponse: Hashable, Sendable, JSON.Coded {
        @Named("eventId")
        public var eventId: String
        @Named("eventTypeName")
        public var eventTypeName: String
        public var status: Coinbase.DeveloperPlatform.WebhookEventResponse.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("retryCount")
        public var retryCount: Int64
        @Named("succeededAt")
        public var succeededAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var response: Coinbase.DeveloperPlatform.WebhookEventResponseDetail?

        public init(
            eventId: String,
            eventTypeName: String,
            status: Coinbase.DeveloperPlatform.WebhookEventResponse.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            retryCount: Int64,
            succeededAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            response: Coinbase.DeveloperPlatform.WebhookEventResponseDetail? = nil
        ) {
            self.eventId = eventId
            self.eventTypeName = eventTypeName
            self.status = status
            self.createdAt = createdAt
            self.retryCount = retryCount
            self.succeededAt = succeededAt
            self.response = response
        }
    }
}

extension Coinbase.DeveloperPlatform.WebhookEventResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "processing": .processing
            case "succeeded": .succeeded
            case "failed": .failed
            case "retrying": .retrying
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .processing: "processing"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .retrying: "retrying"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.WebhookEventResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case succeeded
        case failed
        case retrying
        case other(String)
    }
}
