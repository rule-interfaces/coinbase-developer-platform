public import Coinbase_DeveloperPlatform_Contracts_1

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Send {
    public struct Transaction: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Send {
    public var transaction: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Send.Transaction { .init(contract: contract, userId: userId) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Send.Transaction {
    public func create(
        address: String,
        network: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Transaction.Request.Create.Network,
        transaction: String,
        projectId: String? = nil,
        walletSecretId: String? = nil,
        useCdpSponsor: Bool? = nil,
        xIdempotencyKey: String? = nil,
        xDeveloperAuth: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Transaction.Reply.Create {
        try await self.contract.embeddedWalletApi.endUsers.solana.send.transaction.create(
            userId: self.userId,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Transaction.Request.CreateQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Transaction.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey, xDeveloperAuth: xDeveloperAuth),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Transaction.Request.Create(
                address: address,
                network: network,
                transaction: transaction,
                walletSecretId: walletSecretId,
                useCdpSponsor: useCdpSponsor
            )
        )
    }
}
