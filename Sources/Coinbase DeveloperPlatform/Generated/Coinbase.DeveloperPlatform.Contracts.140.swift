public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Data.Evm {
    public struct TokenOwnership: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Evm {
    public var tokenOwnership: Coinbase.DeveloperPlatform.Path.Data.Evm.TokenOwnership { .init(contract: contract) }
}
