public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User {
    public struct Address: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User {
    public var address: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Address { .init(contract: contract, userId: userId) }
}
