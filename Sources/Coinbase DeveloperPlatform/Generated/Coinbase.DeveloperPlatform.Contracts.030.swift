public import Coinbase_DeveloperPlatform_Contracts_1

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Send {
    public struct Transaction: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Send {
    public var transaction: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Send.Transaction { .init(contract: contract, userId: userId) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Send.Transaction {
    public func create(
        address: String,
        network: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Send.Transaction.Request.Create.Network,
        transaction: String,
        projectId: String? = nil,
        walletSecretId: String? = nil,
        xIdempotencyKey: String? = nil,
        xDeveloperAuth: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Send.Transaction.Reply.Create {
        try await self.contract.embeddedWalletApi.endUsers.evm.send.transaction.create(
            userId: self.userId,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Send.Transaction.Request.CreateQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Send.Transaction.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey, xDeveloperAuth: xDeveloperAuth),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Send.Transaction.Request.Create(
                address: address,
                network: network,
                transaction: transaction,
                walletSecretId: walletSecretId
            )
        )
    }
}
