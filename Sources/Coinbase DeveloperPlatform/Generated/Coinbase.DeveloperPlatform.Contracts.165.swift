public import Coinbase_DeveloperPlatform_Contracts_2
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
        channel: CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create.Channel,
        destination: CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create.Destination,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.OnrampVerificationInitiation {
        try await self.contract.onramp.verifications.create(
            CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create(channel: channel, destination: destination)
        )
    }
}
