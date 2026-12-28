public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Address.Item.Delegation {
    public struct Revoke: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Address.Item.Delegation {
    public var revoke: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Address.Item.Delegation.Revoke { .init(contract: contract, userId: userId, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Address.Item.Delegation.Revoke {
    public func create(
        _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request.CreateQuery,
        _ headers: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) {
        try await self.contract.embeddedWalletApi.endUsers.address.delegation.revoke.create(userId: self.userId, address: self.address, query, headers, request)
    }
}
