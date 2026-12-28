public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(
                subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Events.Request.GetQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookEventListResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Events: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/data/webhooks/subscriptions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "events"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Events.Request.GetQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Events {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Events.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("eventId")
        public var eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("minCreatedAt")
        public var minCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("maxCreatedAt")
        public var maxCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("eventTypeNames")
        public var eventTypeNames: String?

        public init(
            eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            minCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventTypeNames: String? = nil
        ) {
            self.eventId = eventId
            self.minCreatedAt = minCreatedAt
            self.maxCreatedAt = maxCreatedAt
            self.eventTypeNames = eventTypeNames
        }
    }
}
