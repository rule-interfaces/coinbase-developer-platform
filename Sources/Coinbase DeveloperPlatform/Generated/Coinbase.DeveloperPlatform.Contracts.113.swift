public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct PolicyEngine: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var policyEngine: Coinbase.DeveloperPlatform.Path.PolicyEngine { .init(contract: contract) }
}
