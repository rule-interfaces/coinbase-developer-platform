import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.X402.Discovery {
    public struct Bundle: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let bundleSlug: String
    }
}

extension Coinbase.DeveloperPlatform.Path.X402.Discovery {
    public func bundle(_ bundleSlug: String) -> Coinbase.DeveloperPlatform.Path.X402.Discovery.Bundle { .init(contract: contract, bundleSlug: bundleSlug) }
}

extension Coinbase.DeveloperPlatform.Path.X402.Discovery.Bundle {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402BundleResponse {
        try await self.contract.x402.discovery.bundles.get(bundleSlug: self.bundleSlug)
    }
}
