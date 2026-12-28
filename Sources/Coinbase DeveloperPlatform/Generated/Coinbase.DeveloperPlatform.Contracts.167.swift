public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public struct Sessions: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public var sessions: Coinbase.DeveloperPlatform.Path.Onramp.Sessions { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Sessions {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Reply.Create {
        try await self.contract.onramp.sessions.create(headers, request)
    }
}
