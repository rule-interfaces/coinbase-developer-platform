public import Coder
public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription {
    public struct Matches: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription {
    public var matches: Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription.Matches { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription.Matches {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        minCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        eventTypes: String? = nil,
        status: CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches.Request.ListQuery.Status? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookMatchListResponse {
        try await self.contract.data.webhooks.subscriptions.matches.list(
            subscriptionId: self.subscriptionId,
            CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches.Request.ListQuery(
                pageSize: pageSize,
                pageToken: pageToken,
                eventId: eventId,
                minCreatedAt: minCreatedAt,
                maxCreatedAt: maxCreatedAt,
                eventTypes: eventTypes,
                status: status
            )
        )
    }
}
