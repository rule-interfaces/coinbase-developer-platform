public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import JSON

extension Coinbase.DeveloperPlatform.Path.X402.Discovery {
    public struct Mcp: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.X402.Discovery {
    public var mcp: Coinbase.DeveloperPlatform.Path.X402.Discovery.Mcp { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.X402.Discovery.Mcp {
    public func create(
        method: String,
        id: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request.Create.Id? = nil,
        params: JSON? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402McpResponse {
        try await self.contract.x402.discovery.mcp.create(CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request.Create(method: method, id: id, params: params))
    }
}
