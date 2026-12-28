public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile {
    public struct Sessions: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile {
    public var sessions: Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Sessions { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Sessions {
    public func create(
        challenge: String,
        ios: Coinbase.DeveloperPlatform.IosAssertionPayload? = nil,
        android: Coinbase.DeveloperPlatform.AndroidIntegrityPayload? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Reply.Create {
        try await self.contract.onramp.mobile.sessions.create(CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Request.Create(challenge: challenge, ios: ios, android: android))
    }
}
