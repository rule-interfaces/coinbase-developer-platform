public import Coinbase_DeveloperPlatform_Contracts_2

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
        network: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.Create.Network,
        transaction: String,
        useCdpSponsor: Bool? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Reply.Create {
        try await self.contract.solana.accounts.send.transaction.create(
            CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.Create(network: network, transaction: transaction, useCdpSponsor: useCdpSponsor)
        )
    }
}
