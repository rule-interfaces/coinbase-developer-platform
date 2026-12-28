import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.X402.Discovery {
    public struct Resources: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.X402.Discovery {
    public var resources: Coinbase.DeveloperPlatform.Path.X402.Discovery.Resources { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.X402.Discovery.Resources {
    public func list(type: String? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402DiscoveryResourcesResponse {
        try await self.contract.x402.discovery.resources.list(CoinbaseDeveloperPlatformContracts2.X402.Discovery.Resources.Request.ListQuery(type: type, limit: limit, offset: offset))
    }
}
