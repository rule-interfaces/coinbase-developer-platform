public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Acceptance {
    public struct TopUpLinks: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Acceptance {
    public var topUpLinks: Coinbase.DeveloperPlatform.Path.Acceptance.TopUpLinks { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Acceptance.TopUpLinks {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.TopUpLink {
        try await self.contract.acceptance.topUpLinks.create(headers, request)
    }
}
