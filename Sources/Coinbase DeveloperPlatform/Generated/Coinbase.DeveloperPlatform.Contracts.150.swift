public import Coder
import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import IETF_RFC_9562

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription {
    public struct Match: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let matchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription {
    public func match(_ matchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription.Match {
        .init(contract: contract, subscriptionId: subscriptionId, matchId: matchId)
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Webhooks.Subscription.Match {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookMatchResponse {
        try await self.contract.data.webhooks.subscriptions.matches.get(subscriptionId: self.subscriptionId, matchId: self.matchId)
    }
}
