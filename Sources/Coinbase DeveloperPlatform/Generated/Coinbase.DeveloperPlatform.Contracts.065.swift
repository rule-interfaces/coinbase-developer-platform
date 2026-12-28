public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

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
        _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.SendQuery,
        _ headers: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.SendHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.Send
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Reply.Send {
        try await self.contract.embeddedWalletApi.endUsers.solana.send.send(userId: self.userId, address: self.address, asset: self.asset, query, headers, request)
    }
}
