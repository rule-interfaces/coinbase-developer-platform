public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Item {
    public struct Sign: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Item {
    public var sign: Coinbase.DeveloperPlatform.Path.Solana.Accounts.Item.Sign { .init(contract: contract, address: address) }
}
