public import Coinbase_DeveloperPlatform_Contracts_2

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Item.Sign {
    public struct Transaction: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Item.Sign {
    public var transaction: Coinbase.DeveloperPlatform.Path.Solana.Accounts.Item.Sign.Transaction { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Item.Sign.Transaction {
    public func create(
        transaction: String,
        network: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Transaction.Request.Create.Network? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Transaction.Reply.Create {
        try await self.contract.solana.accounts.sign.transaction.create(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Transaction.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Transaction.Request.Create(transaction: transaction, network: network)
        )
    }
}
