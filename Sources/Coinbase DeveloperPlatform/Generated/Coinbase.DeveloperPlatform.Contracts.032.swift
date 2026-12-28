public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Eip7702 {
    public struct Delegation: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Eip7702 {
    public var delegation: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Eip7702.Delegation { .init(contract: contract, userId: userId) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Eip7702.Delegation {
    public func create(
        _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.CreateQuery,
        _ headers: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Reply.Create {
        try await self.contract.embeddedWalletApi.endUsers.evm.eip7702.delegation.create(userId: self.userId, query, headers, request)
    }
}
