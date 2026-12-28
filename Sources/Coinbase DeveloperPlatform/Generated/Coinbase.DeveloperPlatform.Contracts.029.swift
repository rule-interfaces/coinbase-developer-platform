public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm {
    public struct Send: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm {
    public var send: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Send { .init(contract: contract, userId: userId) }
}
