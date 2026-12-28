public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookMatchResponse: Hashable, Sendable, JSON.Coded {
        @Named("eventId")
        public var eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("matchId")
        public var matchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("subscriptionId")
        public var subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("eventType")
        public var eventType: String
        public var status: Coinbase.DeveloperPlatform.WebhookMatchResponse.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("occurredAt")
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("attemptCount")
        public var attemptCount: Int64
        @Named("succeededAt")
        public var succeededAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var payload: JSON?
        @Named("latestAttempt")
        public var latestAttempt: Coinbase.DeveloperPlatform.WebhookDeliveryAttempt?
        @Named("nextAttemptAt")
        public var nextAttemptAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            matchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventType: String,
            status: Coinbase.DeveloperPlatform.WebhookMatchResponse.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            attemptCount: Int64,
            succeededAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            payload: JSON? = nil,
            latestAttempt: Coinbase.DeveloperPlatform.WebhookDeliveryAttempt? = nil,
            nextAttemptAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.eventId = eventId
            self.matchId = matchId
            self.subscriptionId = subscriptionId
            self.eventType = eventType
            self.status = status
            self.createdAt = createdAt
            self.occurredAt = occurredAt
            self.attemptCount = attemptCount
            self.succeededAt = succeededAt
            self.payload = payload
            self.latestAttempt = latestAttempt
            self.nextAttemptAt = nextAttemptAt
        }
    }
}

extension Coinbase.DeveloperPlatform.WebhookMatchResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "retrying": .retrying
            case "abandoned": .abandoned
            case "succeeded": .succeeded
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .retrying: "retrying"
        case .abandoned: "abandoned"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.WebhookMatchResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retrying
        case abandoned
        case succeeded
        case failed
        case other(String)
    }
}
