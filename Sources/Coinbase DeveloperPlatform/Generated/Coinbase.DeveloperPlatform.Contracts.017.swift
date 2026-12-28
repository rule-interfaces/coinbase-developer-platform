public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EndUsers {
    public struct Import: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.EndUsers {
    public var `import`: Coinbase.DeveloperPlatform.Path.EndUsers.Import { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.EndUsers.Import {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EndUser {
        try await self.contract.endUsers.`import`.create(headers, request)
    }
}
