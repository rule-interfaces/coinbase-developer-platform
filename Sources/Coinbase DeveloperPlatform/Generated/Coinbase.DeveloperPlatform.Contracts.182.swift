import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Account {
    public struct Asset: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let accountId: String
        package let asset: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Account {
    public func asset(_ asset: String) -> Coinbase.DeveloperPlatform.Path.Account.Asset { .init(contract: contract, accountId: accountId, asset: asset) }
}

extension Coinbase.DeveloperPlatform.Path.Account.Asset {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Balance {
        try await self.contract.accounts.balances.get(accountId: self.accountId, asset: self.asset)
    }
}
