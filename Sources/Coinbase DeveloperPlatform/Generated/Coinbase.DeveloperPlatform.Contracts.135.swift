public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Data {
    public struct Query: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Data {
    public var query: Coinbase.DeveloperPlatform.Path.Data.Query { .init(contract: contract) }
}
