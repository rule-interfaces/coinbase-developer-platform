public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts {
    public struct ByName: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts {
    public var byName: Coinbase.DeveloperPlatform.Path.Evm.Accounts.ByName { .init(contract: contract) }
}
