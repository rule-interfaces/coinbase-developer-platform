public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Solana {
    public struct Faucet: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana {
    public var faucet: Coinbase.DeveloperPlatform.Path.Solana.Faucet { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Faucet {
    public func create(
        address: String,
        token: CoinbaseDeveloperPlatformContracts2.Solana.Faucet.Request.Create.Token
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Faucet.Reply.Create {
        try await self.contract.solana.faucet.create(CoinbaseDeveloperPlatformContracts2.Solana.Faucet.Request.Create(address: address, token: token))
    }
}
