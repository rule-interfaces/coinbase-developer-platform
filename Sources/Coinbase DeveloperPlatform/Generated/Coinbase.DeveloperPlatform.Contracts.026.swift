public import Coinbase_DeveloperPlatform_Contracts_1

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
        address: String,
        transaction: String,
        projectId: String? = nil,
        walletSecretId: String? = nil,
        xIdempotencyKey: String? = nil,
        xDeveloperAuth: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Transaction.Reply.Create {
        try await self.contract.embeddedWalletApi.endUsers.evm.sign.transaction.create(
            userId: self.userId,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Transaction.Request.CreateQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Transaction.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey, xDeveloperAuth: xDeveloperAuth),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Transaction.Request.Create(address: address, transaction: transaction, walletSecretId: walletSecretId)
        )
    }
}
