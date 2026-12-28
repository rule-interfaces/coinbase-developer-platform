public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Item {
    public struct Lend: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Item {
    public var lend: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Item.Lend { .init(contract: contract, userId: userId, address: address) }
}
