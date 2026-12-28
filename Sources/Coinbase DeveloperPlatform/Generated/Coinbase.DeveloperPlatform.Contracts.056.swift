public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User {
    public struct Solana: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User {
    public var solana: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana { .init(contract: contract, userId: userId) }
}
