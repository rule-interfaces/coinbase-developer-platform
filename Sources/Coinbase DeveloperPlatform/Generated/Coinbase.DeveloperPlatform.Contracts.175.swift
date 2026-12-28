public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Coinbase.DeveloperPlatform.Path.Onramp.Limits {
    public struct Upgrade: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Limits {
    public var upgrade: Coinbase.DeveloperPlatform.Path.Onramp.Limits.Upgrade { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Limits.Upgrade {
    public func create(
        userId: String,
        interactionMode: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create.InteractionMode? = nil,
        fields: Coinbase.DeveloperPlatform.OnrampLimitUpgradeIdentityFields? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Reply.CreateReply {
        try await self.contract.onramp.limits.upgrade.create(
            CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create(userId: userId, interactionMode: interactionMode, fields: fields)
        ).body
    }

    public func createReply(
        userId: String,
        interactionMode: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create.InteractionMode? = nil,
        fields: Coinbase.DeveloperPlatform.OnrampLimitUpgradeIdentityFields? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Reply.CreateReply> {
        try await self.contract.onramp.limits.upgrade.create(CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create(userId: userId, interactionMode: interactionMode, fields: fields))
    }
}
