public import Coder
public import Coinbase_DeveloperPlatform_Contracts_1
public import IETF_RFC_3339

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Address.Item {
    public struct Delegation: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Address.Item {
    public var delegation: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Address.Item.Delegation { .init(contract: contract, userId: userId, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Address.Item.Delegation {
    public func get(projectId: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Reply.Get {
        try await self.contract.embeddedWalletApi.endUsers.address.delegation.get(
            userId: self.userId,
            address: self.address,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Request.GetQuery(projectId: projectId)
        )
    }

    public func create(
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        walletSecretId: String,
        projectId: String? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Reply.Create {
        try await self.contract.embeddedWalletApi.endUsers.address.delegation.create(
            userId: self.userId,
            address: self.address,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Request.CreateQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Request.Create(expiresAt: expiresAt, walletSecretId: walletSecretId)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(projectId: String? = nil, walletSecretId: String? = nil, xDeveloperAuth: String? = nil, xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) {
        try await self.contract.embeddedWalletApi.endUsers.address.delegation.delete(
            userId: self.userId,
            address: self.address,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Request.DeleteQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Request.DeleteHeaders(xDeveloperAuth: xDeveloperAuth, xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Request.Delete(walletSecretId: walletSecretId)
        )
    }
}
