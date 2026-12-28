public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Data {
    public struct Webhooks: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Data {
    public var webhooks: Coinbase.DeveloperPlatform.Path.Data.Webhooks { .init(contract: contract) }
}
