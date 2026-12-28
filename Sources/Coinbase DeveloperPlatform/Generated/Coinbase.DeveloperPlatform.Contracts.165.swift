public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public struct Verifications: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public var verifications: Coinbase.DeveloperPlatform.Path.Onramp.Verifications { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Verifications {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.OnrampVerificationInitiation {
        try await self.contract.onramp.verifications.create(headers, request)
    }
}
