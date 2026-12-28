public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Lend {
    public struct Vaults: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Lend {
    public var vaults: Coinbase.DeveloperPlatform.Path.Lend.Vaults { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Lend.Vaults {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Lend.Vaults.Reply.List {
        try await self.contract.lend.vaults.list(CoinbaseDeveloperPlatformContracts2.Lend.Vaults.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }
}
