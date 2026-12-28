public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm {
    public struct TokenBalances: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm {
    public var tokenBalances: Coinbase.DeveloperPlatform.Path.Evm.TokenBalances { .init(contract: contract) }
}
