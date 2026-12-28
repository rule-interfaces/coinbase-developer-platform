public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.X402 {
    public struct Discovery: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.X402 {
    public var discovery: Coinbase.DeveloperPlatform.Path.X402.Discovery { .init(contract: contract) }
}
