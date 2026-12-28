public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts {
    public struct Send: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts {
    public var send: Coinbase.DeveloperPlatform.Path.Solana.Accounts.Send { .init(contract: contract) }
}
