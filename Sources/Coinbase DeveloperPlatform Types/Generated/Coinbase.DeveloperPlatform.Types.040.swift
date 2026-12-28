public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookDeliveryResponse: Hashable, Sendable, JSON.Coded {
        @Named("deliveryId")
        public var deliveryId: String
        @Named("matchId")
        public var matchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("eventId")
        public var eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("subscriptionId")
        public var subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var attempt: Coinbase.DeveloperPlatform.WebhookDeliveryAttempt

        public init(
            deliveryId: String,
            matchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            attempt: Coinbase.DeveloperPlatform.WebhookDeliveryAttempt
        ) {
            self.deliveryId = deliveryId
            self.matchId = matchId
            self.eventId = eventId
            self.subscriptionId = subscriptionId
            self.attempt = attempt
        }
    }
}
