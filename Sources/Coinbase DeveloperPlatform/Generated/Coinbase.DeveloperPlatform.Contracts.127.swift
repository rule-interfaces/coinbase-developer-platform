public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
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

    public func update(
        _ headers: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.UpdateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.Update
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SolanaAccount {
        try await self.contract.solana.accounts.update(address: self.address, headers, request)
    }

    public func export(
        _ headers: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.ExportAddressHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.ExportAddress
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Reply.ExportAddress {
        try await self.contract.solana.accounts.exportAddress(address: self.address, headers, request)
    }
}
