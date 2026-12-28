public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts {
    public struct Import: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts {
    public var `import`: Coinbase.DeveloperPlatform.Path.Evm.Accounts.Import { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Import {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmAccount {
        try await self.contract.evm.accounts.`import`.create(headers, request)
    }
}
