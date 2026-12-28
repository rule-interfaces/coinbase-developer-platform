public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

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
        _ headers: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Reply.Create {
        try await self.contract.solana.accounts.sign.message.create(address: self.address, headers, request)
    }
}
