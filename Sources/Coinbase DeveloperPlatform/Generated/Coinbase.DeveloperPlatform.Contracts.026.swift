public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Sign {
    public struct Transaction: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Sign {
    public var transaction: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Sign.Transaction { .init(contract: contract, userId: userId) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Sign.Transaction {
    public func create(
        _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Transaction.Request.CreateQuery,
        _ headers: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Transaction.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Transaction.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Transaction.Reply.Create {
        try await self.contract.embeddedWalletApi.endUsers.evm.sign.transaction.create(userId: self.userId, query, headers, request)
    }
}
