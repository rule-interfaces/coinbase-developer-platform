public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct Acceptance: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var acceptance: Coinbase.DeveloperPlatform.Path.Acceptance { .init(contract: contract) }
}
