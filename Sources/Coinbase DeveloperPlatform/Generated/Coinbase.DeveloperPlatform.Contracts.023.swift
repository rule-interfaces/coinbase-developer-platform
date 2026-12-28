public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi {
    public struct User: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi {
    public func user(_ userId: String) -> Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User { .init(contract: contract, userId: userId) }
}
