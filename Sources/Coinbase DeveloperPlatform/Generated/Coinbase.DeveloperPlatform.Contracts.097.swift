public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions {
    public struct List: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions {
    public var list: Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions.List { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.SpendPermissions.List {
    public func get(
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.List.Reply.Get {
        try await self.contract.evm.smartAccounts.spendPermissions.list.get(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.List.Request.GetQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}
