public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Sign {
    public struct Transaction: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Sign {
    public var transaction: Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Sign.Transaction { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Sign.Transaction {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.Transaction.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.Transaction.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.Transaction.Reply.Create {
        try await self.contract.evm.accounts.sign.transaction.create(address: self.address, headers, request)
    }
}
