public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts {
    public struct Export: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts {
    public var export: Coinbase.DeveloperPlatform.Path.Solana.Accounts.Export { .init(contract: contract) }
}
