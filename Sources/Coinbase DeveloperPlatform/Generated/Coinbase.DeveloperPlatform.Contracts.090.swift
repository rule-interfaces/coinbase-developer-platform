public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Evm {
    public struct SmartAccounts: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm {
    public var smartAccounts: Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Reply.List {
        try await self.contract.evm.smartAccounts.list(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmSmartAccount {
        try await self.contract.evm.smartAccounts.create(headers, request)
    }
}
