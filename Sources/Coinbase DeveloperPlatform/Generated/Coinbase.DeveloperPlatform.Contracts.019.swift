public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi {
    public struct Evm: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi {
    public var evm: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.Evm { .init(contract: contract) }
}
