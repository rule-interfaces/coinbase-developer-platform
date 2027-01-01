public import Coinbase_DeveloperPlatform_Contracts_1

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Item {
    public struct Asset: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
        package let asset: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Item {
    public func asset(_ asset: String) -> Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Item.Asset { .init(contract: contract, userId: userId, address: address, asset: asset) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Solana.Item.Asset {
    public func send(
        to: String,
        amount: String,
        network: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.Send.Network,
        projectId: String? = nil,
        createRecipientAta: Bool? = nil,
        walletSecretId: String? = nil,
        useCdpSponsor: Bool? = nil,
        xIdempotencyKey: String? = nil,
        xDeveloperAuth: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Reply.Send {
        try await self.contract.embeddedWalletApi.endUsers.solana.send.send(
            userId: self.userId,
            address: self.address,
            asset: self.asset,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.SendQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.SendHeaders(xIdempotencyKey: xIdempotencyKey, xDeveloperAuth: xDeveloperAuth),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.Send(
                to: to,
                amount: amount,
                network: network,
                createRecipientAta: createRecipientAta,
                walletSecretId: walletSecretId,
                useCdpSponsor: useCdpSponsor
            )
        )
    }
}
