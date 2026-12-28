public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Solana.TokenBalances {
    public struct Item: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let network: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana.TokenBalances {
    public func callAsFunction(_ network: String, _ address: String) -> Coinbase.DeveloperPlatform.Path.Solana.TokenBalances.Item { .init(contract: contract, network: network, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Solana.TokenBalances.Item {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.TokenBalances.Reply.List {
        try await self.contract.solana.tokenBalances.list(
            network: self.network,
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Solana.TokenBalances.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}
