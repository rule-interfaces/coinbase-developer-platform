public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Export {
    public struct ByName: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Export {
    public var byName: Coinbase.DeveloperPlatform.Path.Evm.Accounts.Export.ByName { .init(contract: contract) }
}
