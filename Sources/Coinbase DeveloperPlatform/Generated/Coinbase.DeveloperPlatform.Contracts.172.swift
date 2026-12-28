import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Attestation {
    public struct Challenges: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Attestation {
    public var challenges: Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Attestation.Challenges { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Attestation.Challenges {
    public func create() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.IosAttestationChallenge {
        try await self.contract.onramp.mobile.attestation.challenges.create()
    }
}
