public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana {
    public struct Sign: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana {
    public var sign: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Sign { .init(contract: contract, userId: userId) }
}
