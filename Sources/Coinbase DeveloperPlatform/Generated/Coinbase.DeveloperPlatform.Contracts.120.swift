import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.ByName {
    public struct Item: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let name: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.ByName {
    public func callAsFunction(_ name: String) -> Coinbase.DeveloperPlatform.Path.Solana.Accounts.ByName.Item { .init(contract: contract, name: name) }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.ByName.Item {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SolanaAccount { try await self.contract.solana.accounts.byName.get(name: self.name) }
}
