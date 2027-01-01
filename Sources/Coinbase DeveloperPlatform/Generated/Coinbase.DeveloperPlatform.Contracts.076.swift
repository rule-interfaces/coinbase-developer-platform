public import Coinbase_DeveloperPlatform_Contracts_2

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Send {
    public struct Transaction: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Send {
    public var transaction: Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Send.Transaction { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Send.Transaction {
    public func create(
        network: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request.Create.Network,
        transaction: String,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Reply.Create {
        try await self.contract.evm.accounts.send.transaction.create(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request.Create(network: network, transaction: transaction)
        )
    }
}
