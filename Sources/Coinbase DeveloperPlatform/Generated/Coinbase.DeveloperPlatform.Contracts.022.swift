public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi {
    public struct EndUsers: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi {
    public var endUsers: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.EndUsers { .init(contract: contract) }
}
