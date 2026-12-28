public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Solana {
    public struct TokenBalances: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana {
    public var tokenBalances: Coinbase.DeveloperPlatform.Path.Solana.TokenBalances { .init(contract: contract) }
}
