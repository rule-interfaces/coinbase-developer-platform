public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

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
        _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.CreateQuery,
        _ headers: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Reply.Create {
        try await self.contract.embeddedWalletApi.endUsers.solana.sign.x402Payment.create(userId: self.userId, query, headers, request)
    }
}
