public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address {
    public struct UserOperations: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address {
    public var userOperations: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.UserOperations { .init(contract: contract, userId: userId, address: address) }
}
