public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Export {
    public struct ByName: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Export {
    public var byName: Coinbase.DeveloperPlatform.Path.Solana.Accounts.Export.ByName { .init(contract: contract) }
}
