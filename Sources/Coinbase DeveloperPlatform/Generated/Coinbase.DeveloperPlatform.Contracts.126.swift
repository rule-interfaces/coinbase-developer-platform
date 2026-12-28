public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Send {
    public struct Transaction: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Send {
    public var transaction: Coinbase.DeveloperPlatform.Path.Solana.Accounts.Send.Transaction { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Send.Transaction {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Reply.Create {
        try await self.contract.solana.accounts.send.transaction.create(headers, request)
    }
}
