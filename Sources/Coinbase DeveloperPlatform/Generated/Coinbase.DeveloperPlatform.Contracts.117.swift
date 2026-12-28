public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct Solana: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var solana: Coinbase.DeveloperPlatform.Path.Solana { .init(contract: contract) }
}
