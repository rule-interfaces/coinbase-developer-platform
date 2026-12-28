public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions {
    public struct Revoke: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions {
    public var revoke: Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions.Revoke { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions.Revoke {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation {
        try await self.contract.evm.smartAccounts.spendPermissions.revoke.create(address: self.address, headers, request)
    }
}
