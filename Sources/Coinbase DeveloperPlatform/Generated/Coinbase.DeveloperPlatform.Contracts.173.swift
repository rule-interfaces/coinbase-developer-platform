import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Attestation {
    public struct Registrations: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Attestation {
    public var registrations: Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Attestation.Registrations { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Attestation.Registrations {
    public func create(
        challenge: String,
        ios: Coinbase.DeveloperPlatform.IosAttestationPayload
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.IosAttestationRegistrationResponse {
        try await self.contract.onramp.mobile.attestation.registrations.create(
            CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation.Registrations.Request.Create(challenge: challenge, ios: ios)
        )
    }
}
