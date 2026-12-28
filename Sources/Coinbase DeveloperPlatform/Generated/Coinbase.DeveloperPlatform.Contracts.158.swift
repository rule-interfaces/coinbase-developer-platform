import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.X402.Discovery {
    public struct Merchant: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.X402.Discovery {
    public var merchant: Coinbase.DeveloperPlatform.Path.X402.Discovery.Merchant { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.X402.Discovery.Merchant {
    public func list(payTo: String, limit: Int64? = nil, offset: Int64? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402DiscoveryMerchantResponse {
        try await self.contract.x402.discovery.merchant.list(CoinbaseDeveloperPlatformContracts2.X402.Discovery.Merchant.Request.ListQuery(payTo: payTo, limit: limit, offset: offset))
    }
}
