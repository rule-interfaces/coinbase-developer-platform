public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile {
    public struct Attestation: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile {
    public var attestation: Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Attestation { .init(contract: contract) }
}
