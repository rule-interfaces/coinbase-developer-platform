import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.Evm {
    public struct BorrowProduct: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let borrowProductId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.Evm {
    public func borrowProduct(_ borrowProductId: String) -> Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.Evm.BorrowProduct { .init(contract: contract, borrowProductId: borrowProductId) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.Evm.BorrowProduct {
    public func get(projectId: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.BorrowProduct {
        try await self.contract.embeddedWalletApi.evm.borrowProducts.get(
            borrowProductId: self.borrowProductId,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Request.GetQuery(projectId: projectId)
        )
    }
}
