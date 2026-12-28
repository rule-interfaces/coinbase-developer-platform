public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item {
    public struct Lend: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item {
    public var lend: Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.Lend { .init(contract: contract, address: address) }
}
