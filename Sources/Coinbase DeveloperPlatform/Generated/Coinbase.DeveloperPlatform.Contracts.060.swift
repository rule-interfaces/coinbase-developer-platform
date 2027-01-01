public import Coinbase_DeveloperPlatform_Contracts_1

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Sign {
    public struct X402Payment: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Sign {
    public var x402Payment: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Sign.X402Payment { .init(contract: contract, userId: userId) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Sign.X402Payment {
    public func create(
        paymentRequired: Coinbase.DeveloperPlatform.X402PaymentRequired,
        acceptsIndex: Int64,
        address: String,
        projectId: String? = nil,
        walletSecretId: String? = nil,
        xIdempotencyKey: String? = nil,
        xDeveloperAuth: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Reply.Create {
        try await self.contract.embeddedWalletApi.endUsers.solana.sign.x402Payment.create(
            userId: self.userId,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.CreateQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey, xDeveloperAuth: xDeveloperAuth),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.Create(
                paymentRequired: paymentRequired,
                acceptsIndex: acceptsIndex,
                address: address,
                walletSecretId: walletSecretId
            )
        )
    }
}
