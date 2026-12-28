import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EndUsers.Auth {
    public struct ValidateToken: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.EndUsers.Auth {
    public var validateToken: Coinbase.DeveloperPlatform.Path.EndUsers.Auth.ValidateToken { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.EndUsers.Auth.ValidateToken {
    public func create(accessToken: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EndUser {
        try await self.contract.endUsers.auth.validateToken.create(CoinbaseDeveloperPlatformContracts1.EndUsers.Auth.ValidateToken.Request.Create(accessToken: accessToken))
    }
}
