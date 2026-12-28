public import Coder
import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import IETF_RFC_9562

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription {
    public struct Deliveries: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription {
    public var deliveries: Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription.Deliveries { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription.Deliveries {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        matchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookDeliveryListResponse {
        try await self.contract.data.webhooks.subscriptions.deliveries.list(
            subscriptionId: self.subscriptionId,
            CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Deliveries.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, matchId: matchId)
        )
    }
}
