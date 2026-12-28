public import Coder
public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_9562

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks {
    public struct Subscription: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks {
    public func subscription(_ subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription {
        .init(contract: contract, subscriptionId: subscriptionId)
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookSubscriptionResponse {
        try await self.contract.data.webhooks.subscriptions.get(subscriptionId: self.subscriptionId)
    }

    public func replace(
        eventTypes: [CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Request.Replace.EventTypes],
        isEnabled: Bool,
        target: Coinbase.DeveloperPlatform.WebhookTarget,
        description: String? = nil,
        metadata: [String: String]? = nil,
        labels: [String: String]? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookSubscriptionResponse {
        try await self.contract.data.webhooks.subscriptions.replace(
            subscriptionId: self.subscriptionId,
            CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Request.Replace(
                eventTypes: eventTypes,
                isEnabled: isEnabled,
                target: target,
                description: description,
                metadata: metadata,
                labels: labels
            )
        )
    }

    public func delete() async throws(Coinbase.DeveloperPlatform.Failure) { try await self.contract.data.webhooks.subscriptions.delete(subscriptionId: self.subscriptionId) }
}
