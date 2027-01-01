public import Coinbase_DeveloperPlatform_Contracts_2

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Item.Sign {
    public struct Message: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Item.Sign {
    public var message: Coinbase.DeveloperPlatform.Path.Solana.Accounts.Item.Sign.Message { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Item.Sign.Message {
    public func create(
        message: String,
        encoding: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.Create.Encoding? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Reply.Create {
        try await self.contract.solana.accounts.sign.message.create(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.Create(message: message, encoding: encoding)
        )
    }
}
