public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Data.Evm {
    public struct TokenBalances: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Evm {
    public var tokenBalances: Coinbase.DeveloperPlatform.Path.Data.Evm.TokenBalances { .init(contract: contract) }
}
