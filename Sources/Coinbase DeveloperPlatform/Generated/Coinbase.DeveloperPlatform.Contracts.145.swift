public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks {
    public struct Subscriptions: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks {
    public var subscriptions: Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscriptions { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscriptions {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookSubscriptionListResponse {
        try await self.contract.data.webhooks.subscriptions.list(CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        eventTypes: [CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Request.Create.EventTypes],
        isEnabled: Bool,
        target: Coinbase.DeveloperPlatform.WebhookTarget,
        description: String? = nil,
        metadata: [String: String]? = nil,
        labels: [String: String]? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookSubscriptionResponse {
        try await self.contract.data.webhooks.subscriptions.create(
            CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Request.Create(
                eventTypes: eventTypes,
                isEnabled: isEnabled,
                target: target,
                description: description,
                metadata: metadata,
                labels: labels
            )
        )
    }
}
