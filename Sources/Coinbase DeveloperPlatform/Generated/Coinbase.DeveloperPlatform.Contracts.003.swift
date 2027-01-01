public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types_1
public import Form

extension Coinbase.DeveloperPlatform.Path {
    public struct Accounts: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var accounts: Coinbase.DeveloperPlatform.Path.Accounts { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Accounts {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        owner: Coinbase.DeveloperPlatform.Joined<String>? = nil,
        type: CoinbaseDeveloperPlatformContracts1.Accounts.Request.ListQuery.TypeValue? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Accounts.Reply.List {
        try await self.contract.accounts.list(CoinbaseDeveloperPlatformContracts1.Accounts.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, owner: owner, type: type))
    }

    public func create(
        owner: String? = nil,
        name: String? = nil,
        compliance: Coinbase.DeveloperPlatform.Compliance? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Account {
        try await self.contract.accounts.create(
            CoinbaseDeveloperPlatformContracts1.Accounts.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.Accounts.Request.Create(owner: owner, name: name, compliance: compliance)
        )
    }
}
