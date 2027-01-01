public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path {
    public struct EndUsers: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var endUsers: Coinbase.DeveloperPlatform.Path.EndUsers { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.EndUsers {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        sort: Coinbase.DeveloperPlatform.Joined<CoinbaseDeveloperPlatformContracts1.EndUsers.Request.ListQuery.Sort>? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EndUsers.Reply.List {
        try await self.contract.endUsers.list(CoinbaseDeveloperPlatformContracts1.EndUsers.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, sort: sort))
    }

    public func create(
        authenticationMethods: [Coinbase.DeveloperPlatform.AuthenticationMethod],
        userId: String? = nil,
        evmAccount: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.Create.EvmAccount? = nil,
        solanaAccount: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.Create.SolanaAccount? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EndUser {
        try await self.contract.endUsers.create(
            CoinbaseDeveloperPlatformContracts1.EndUsers.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.EndUsers.Request.Create(authenticationMethods: authenticationMethods, userId: userId, evmAccount: evmAccount, solanaAccount: solanaAccount)
        )
    }
}
