import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Delegation {
    public struct Revoke: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Delegation {
    public var revoke: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Delegation.Revoke { .init(contract: contract, userId: userId) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Delegation.Revoke {
    public func create(projectId: String? = nil, walletSecretId: String? = nil, xDeveloperAuth: String? = nil, xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) {
        try await self.contract.embeddedWalletApi.endUsers.delegation.revoke.create(
            userId: self.userId,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Revoke.Request.CreateQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Revoke.Request.CreateHeaders(xDeveloperAuth: xDeveloperAuth, xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Revoke.Request.Create(walletSecretId: walletSecretId)
        )
    }
}
