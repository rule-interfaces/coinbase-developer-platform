public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Solana {
    public struct Accounts: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana {
    public var accounts: Coinbase.DeveloperPlatform.Path.Solana.Accounts { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Reply.List {
        try await self.contract.solana.accounts.list(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SolanaAccount {
        try await self.contract.solana.accounts.create(headers, request)
    }
}
