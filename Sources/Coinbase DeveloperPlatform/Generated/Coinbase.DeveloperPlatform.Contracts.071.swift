public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts {
    public struct Export: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts {
    public var export: Coinbase.DeveloperPlatform.Path.Evm.Accounts.Export { .init(contract: contract) }
}
