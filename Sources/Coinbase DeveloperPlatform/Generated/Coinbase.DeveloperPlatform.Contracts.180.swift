import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Account {
    public struct Policy: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let accountId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Account {
    public var policy: Coinbase.DeveloperPlatform.Path.Account.Policy { .init(contract: contract, accountId: accountId) }
}

extension Coinbase.DeveloperPlatform.Path.Account.Policy {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.AppliedAccountPolicy { try await self.contract.accounts.policy.get(accountId: self.accountId) }

    public func replace(accountPolicyId: String, xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.AccountPolicy {
        try await self.contract.accounts.policy.replace(
            accountId: self.accountId,
            CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request.ReplaceHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request.Replace(accountPolicyId: accountPolicyId)
        )
    }

    public func delete(xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) {
        try await self.contract.accounts.policy.delete(accountId: self.accountId, CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request.DeleteHeaders(xIdempotencyKey: xIdempotencyKey))
    }
}
