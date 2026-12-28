public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts {
    public struct ByName: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts {
    public var byName: Coinbase.DeveloperPlatform.Path.Solana.Accounts.ByName { .init(contract: contract) }
}
