public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item {
    public struct SpendPermissions: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item {
    public var spendPermissions: Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions {
    public func callAsFunction(
        _ headers: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.RequestValues.CallAsFunctionHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.RequestValues.CallAsFunction
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation {
        try await self.contract.evm.smartAccounts.spendPermissions(address: self.address, headers, request)
    }
}
