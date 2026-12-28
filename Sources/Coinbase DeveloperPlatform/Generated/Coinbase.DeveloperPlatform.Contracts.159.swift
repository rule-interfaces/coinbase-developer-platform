import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.X402.Discovery {
    public struct Search: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.X402.Discovery {
    public var search: Coinbase.DeveloperPlatform.Path.X402.Discovery.Search { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.X402.Discovery.Search {
    public func get(
        query: String? = nil,
        network: String? = nil,
        asset: String? = nil,
        scheme: String? = nil,
        payTo: String? = nil,
        urlSubstring: String? = nil,
        maxUsdPrice: String? = nil,
        extensions: [String]? = nil,
        tags: [String]? = nil,
        bundleSlugs: [String]? = nil,
        curatedOnly: Bool? = nil,
        limit: Int64? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402SearchResourcesResponse {
        try await self.contract.x402.discovery.search.get(
            CoinbaseDeveloperPlatformContracts2.X402.Discovery.Search.Request.GetQuery(
                query: query,
                network: network,
                asset: asset,
                scheme: scheme,
                payTo: payTo,
                urlSubstring: urlSubstring,
                maxUsdPrice: maxUsdPrice,
                extensions: extensions,
                tags: tags,
                bundleSlugs: bundleSlugs,
                curatedOnly: curatedOnly,
                limit: limit
            )
        )
    }
}
