public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct EmbeddedWalletApi: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var embeddedWalletApi: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi { .init(contract: contract) }
}
