public import Coder
import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription {
    public struct Events: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription {
    public var events: Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription.Events { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription.Events {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        minCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        eventTypeNames: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookEventListResponse {
        try await self.contract.data.webhooks.subscriptions.events.get(
            subscriptionId: self.subscriptionId,
            CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Events.Request.GetQuery(
                eventId: eventId,
                minCreatedAt: minCreatedAt,
                maxCreatedAt: maxCreatedAt,
                eventTypeNames: eventTypeNames
            )
        )
    }
}
