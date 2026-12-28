import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.X402.Discovery {
    public struct Bundles: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.X402.Discovery {
    public var bundles: Coinbase.DeveloperPlatform.Path.X402.Discovery.Bundles { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.X402.Discovery.Bundles {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402BundlesResponse { try await self.contract.x402.discovery.bundles.get() }
}
