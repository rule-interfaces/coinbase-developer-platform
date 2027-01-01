public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Evm {
    public struct Accounts: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm {
    public var accounts: Coinbase.DeveloperPlatform.Path.Evm.Accounts { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Reply.List {
        try await self.contract.evm.accounts.list(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(name: String? = nil, accountPolicy: String? = nil, xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmAccount {
        try await self.contract.evm.accounts.create(
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.Create(name: name, accountPolicy: accountPolicy)
        )
    }
}
