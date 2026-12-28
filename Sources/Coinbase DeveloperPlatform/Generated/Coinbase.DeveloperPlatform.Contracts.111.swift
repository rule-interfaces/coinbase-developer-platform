public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Form

extension Coinbase.DeveloperPlatform.Path.Lend {
    public struct Positions: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Lend {
    public var positions: Coinbase.DeveloperPlatform.Path.Lend.Positions { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Lend.Positions {
    public func list(
        address: String,
        vaultIds: Coinbase.DeveloperPlatform.Joined<String>? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Lend.Positions.Reply.List {
        try await self.contract.lend.positions.list(
            CoinbaseDeveloperPlatformContracts2.Lend.Positions.Request.ListQuery(address: address, vaultIds: vaultIds, pageSize: pageSize, pageToken: pageToken)
        )
    }
}
