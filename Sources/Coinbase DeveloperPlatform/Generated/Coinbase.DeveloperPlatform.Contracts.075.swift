public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item {
    public struct Send: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item {
    public var send: Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Send { .init(contract: contract, address: address) }
}
