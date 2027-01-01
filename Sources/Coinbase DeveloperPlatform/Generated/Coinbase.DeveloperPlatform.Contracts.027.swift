public import Coinbase_DeveloperPlatform_Contracts_1

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Sign {
    public struct Message: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Sign {
    public var message: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Sign.Message { .init(contract: contract, userId: userId) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Sign.Message {
    public func create(
        address: String,
        message: String,
        projectId: String? = nil,
        walletSecretId: String? = nil,
        xIdempotencyKey: String? = nil,
        xDeveloperAuth: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Message.Reply.Create {
        try await self.contract.embeddedWalletApi.endUsers.evm.sign.message.create(
            userId: self.userId,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Message.Request.CreateQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Message.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey, xDeveloperAuth: xDeveloperAuth),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Message.Request.Create(address: address, message: message, walletSecretId: walletSecretId)
        )
    }
}
