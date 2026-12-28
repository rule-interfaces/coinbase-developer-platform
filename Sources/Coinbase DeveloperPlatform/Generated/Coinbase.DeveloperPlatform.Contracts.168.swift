public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public struct Mobile: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public var mobile: Coinbase.DeveloperPlatform.Path.Onramp.Mobile { .init(contract: contract) }
}
