public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Item {
    public struct Send: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Item {
    public var send: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Item.Send { .init(contract: contract, userId: userId, address: address) }
}
