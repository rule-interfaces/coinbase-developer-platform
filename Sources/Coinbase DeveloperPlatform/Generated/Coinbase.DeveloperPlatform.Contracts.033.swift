public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm {
    public struct SmartAccounts: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm {
    public var smartAccounts: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.SmartAccounts { .init(contract: contract, userId: userId) }
}
