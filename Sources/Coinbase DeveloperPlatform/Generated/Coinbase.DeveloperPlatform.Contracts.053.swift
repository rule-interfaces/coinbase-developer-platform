public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Address {
    public struct Item: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Address {
    public func callAsFunction(_ address: String) -> Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Address.Item { .init(contract: contract, userId: userId, address: address) }
}
