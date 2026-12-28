public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts {
    public struct ByName: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts {
    public var byName: Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.ByName { .init(contract: contract) }
}
