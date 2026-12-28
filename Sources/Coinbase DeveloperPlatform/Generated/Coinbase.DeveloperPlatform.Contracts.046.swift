public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Form

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Item.Lend {
    public struct Positions: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Item.Lend {
    public var positions: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Item.Lend.Positions { .init(contract: contract, userId: userId, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Item.Lend.Positions {
    public func list(
        vaultIds: Coinbase.DeveloperPlatform.Joined<String>? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        projectId: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Positions.Reply.List {
        try await self.contract.embeddedWalletApi.endUsers.evm.lend.positions.list(
            userId: self.userId,
            address: self.address,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Positions.Request.ListQuery(vaultIds: vaultIds, pageSize: pageSize, pageToken: pageToken, projectId: projectId)
        )
    }
}
