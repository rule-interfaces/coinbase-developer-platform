public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm {
    public struct Eip7702: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm {
    public var eip7702: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Eip7702 { .init(contract: contract, userId: userId) }
}
