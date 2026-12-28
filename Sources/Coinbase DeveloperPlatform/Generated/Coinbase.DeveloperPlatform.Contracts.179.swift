import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path {
    public struct Account: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let accountId: String
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public func account(_ accountId: String) -> Coinbase.DeveloperPlatform.Path.Account { .init(contract: contract, accountId: accountId) }
}

extension Coinbase.DeveloperPlatform.Path.Account {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Account { try await self.contract.accounts.get(accountId: self.accountId) }
}
