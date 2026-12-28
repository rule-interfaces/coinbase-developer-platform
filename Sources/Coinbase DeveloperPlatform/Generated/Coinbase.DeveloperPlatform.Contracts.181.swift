public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Account {
    public struct Balances: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let accountId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Account {
    public var balances: Coinbase.DeveloperPlatform.Path.Account.Balances { .init(contract: contract, accountId: accountId) }
}

extension Coinbase.DeveloperPlatform.Path.Account.Balances {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Accounts.Balances.Reply.List {
        try await self.contract.accounts.balances.list(accountId: self.accountId, CoinbaseDeveloperPlatformContracts1.Accounts.Balances.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }
}
