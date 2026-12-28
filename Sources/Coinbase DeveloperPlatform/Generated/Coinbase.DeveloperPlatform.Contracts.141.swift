import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Data.Evm.TokenOwnership {
    public struct Item: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let network: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Evm.TokenOwnership {
    public func callAsFunction(_ network: String, _ address: String) -> Coinbase.DeveloperPlatform.Path.Data.Evm.TokenOwnership.Item { .init(contract: contract, network: network, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Data.Evm.TokenOwnership.Item {
    public func list() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.AccountTokenAddressesResponse {
        try await self.contract.data.evm.tokenOwnership.list(network: self.network, address: self.address)
    }
}
