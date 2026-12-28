public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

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
        _ headers: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EndUser {
        try await self.contract.endUsers.create(headers, request)
    }
}
