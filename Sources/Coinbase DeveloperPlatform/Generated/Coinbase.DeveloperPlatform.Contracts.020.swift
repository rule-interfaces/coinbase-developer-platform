public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.Evm {
    public struct BorrowProducts: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.Evm {
    public var borrowProducts: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.Evm.BorrowProducts { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.Evm.BorrowProducts {
    public func list(
        projectId: String? = nil,
        network: String? = nil,
        protocol: String? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Reply.List {
        try await self.contract.embeddedWalletApi.evm.borrowProducts.list(
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Request.ListQuery(
                projectId: projectId,
                network: network,
                protocol: `protocol`,
                pageSize: pageSize,
                pageToken: pageToken
            )
        )
    }
}
