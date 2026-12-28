import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts {
    public struct Item: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts {
    public func callAsFunction(_ address: String) -> Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmSmartAccount { try await self.contract.evm.smartAccounts.get(address: self.address) }

    public func update(name: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmSmartAccount {
        try await self.contract.evm.smartAccounts.update(address: self.address, CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.Update(name: name))
    }
}
