import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Lend {
    public struct Vault: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let vaultId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Lend {
    public func vault(_ vaultId: String) -> Coinbase.DeveloperPlatform.Path.Lend.Vault { .init(contract: contract, vaultId: vaultId) }
}

extension Coinbase.DeveloperPlatform.Path.Lend.Vault {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Vault { try await self.contract.lend.vaults.get(vaultId: self.vaultId) }
}
