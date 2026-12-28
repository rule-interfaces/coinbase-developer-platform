public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User {
    public struct Evm: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User {
    public var evm: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm { .init(contract: contract, userId: userId) }
}
