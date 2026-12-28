import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.ByName {
    public struct Item: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let name: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.ByName {
    public func callAsFunction(_ name: String) -> Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.ByName.Item { .init(contract: contract, name: name) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.ByName.Item {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmSmartAccount { try await self.contract.evm.smartAccounts.byName.get(name: self.name) }
}
