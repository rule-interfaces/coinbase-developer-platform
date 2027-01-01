public import Coinbase_DeveloperPlatform_Contracts_1

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User {
    public struct Delegation: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User {
    public var delegation: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Delegation { .init(contract: contract, userId: userId) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Delegation {
    public func get(projectId: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Reply.Get {
        try await self.contract.embeddedWalletApi.endUsers.delegation.get(
            userId: self.userId,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.GetQuery(projectId: projectId)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(projectId: String? = nil, walletSecretId: String? = nil, xDeveloperAuth: String? = nil, xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) {
        try await self.contract.embeddedWalletApi.endUsers.delegation.delete(
            userId: self.userId,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.DeleteQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.DeleteHeaders(xDeveloperAuth: xDeveloperAuth, xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.Delete(walletSecretId: walletSecretId)
        )
    }
}
