public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts {
    public struct Item: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts {
    public func callAsFunction(_ address: String) -> Coinbase.DeveloperPlatform.Path.Solana.Accounts.Item { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Item {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SolanaAccount { try await self.contract.solana.accounts.get(address: self.address) }

    public func update(name: String? = nil, accountPolicy: String? = nil, xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SolanaAccount {
        try await self.contract.solana.accounts.update(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.UpdateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.Update(name: name, accountPolicy: accountPolicy)
        )
    }

    public func export(
        exportEncryptionKey: String,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Reply.ExportAddress {
        try await self.contract.solana.accounts.exportAddress(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.ExportAddressHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.ExportAddress(exportEncryptionKey: exportEncryptionKey)
        )
    }
}
