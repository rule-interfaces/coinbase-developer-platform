public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Export.ByName {
    public struct Item: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let name: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Export.ByName {
    public func callAsFunction(_ name: String) -> Coinbase.DeveloperPlatform.Path.Solana.Accounts.Export.ByName.Item { .init(contract: contract, name: name) }
}

extension Coinbase.DeveloperPlatform.Path.Solana.Accounts.Export.ByName.Item {
    public func export(
        _ headers: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Request.ExportHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Request.Export
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Reply.Export {
        try await self.contract.solana.accounts.export.byName.export(name: self.name, headers, request)
    }
}
