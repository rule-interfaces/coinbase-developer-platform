public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Data.Query {
    public struct Run: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Query {
    public var run: Coinbase.DeveloperPlatform.Path.Data.Query.Run { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Data.Query.Run {
    public func create(
        sql: String,
        cache: CoinbaseDeveloperPlatformContracts2.Data.Query.Run.Request.Create.Cache? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.OnchainDataResult {
        try await self.contract.data.query.run.create(CoinbaseDeveloperPlatformContracts2.Data.Query.Run.Request.Create(sql: sql, cache: cache))
    }
}
