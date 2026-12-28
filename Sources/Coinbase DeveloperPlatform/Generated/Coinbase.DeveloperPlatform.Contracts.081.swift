public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item {
    public struct Eip7702: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item {
    public var eip7702: Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Eip7702 { .init(contract: contract, address: address) }
}
