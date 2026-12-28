public import Coder
import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import IETF_RFC_9562

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription {
    public struct Delivery: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let deliveryId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription {
    public func delivery(_ deliveryId: String) -> Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription.Delivery {
        .init(contract: contract, subscriptionId: subscriptionId, deliveryId: deliveryId)
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription.Delivery {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookDeliveryResponse {
        try await self.contract.data.webhooks.subscriptions.deliveries.get(subscriptionId: self.subscriptionId, deliveryId: self.deliveryId)
    }
}
