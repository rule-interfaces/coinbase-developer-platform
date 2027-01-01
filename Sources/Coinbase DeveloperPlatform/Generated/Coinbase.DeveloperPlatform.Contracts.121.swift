import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts {
    public struct Import: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts {
    public var `import`: Coinbase.DeveloperPlatform.Path.Solana.Accounts.Import { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Import {
    public func create(encryptedPrivateKey: String, name: String? = nil, xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SolanaAccount {
        try await self.contract.solana.accounts.`import`.create(
            CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Import.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Import.Request.Create(encryptedPrivateKey: encryptedPrivateKey, name: name)
        )
    }
}
