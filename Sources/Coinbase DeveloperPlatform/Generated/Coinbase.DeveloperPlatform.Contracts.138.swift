public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Data.Query {
    public struct Schema: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Query {
    public var schema: Coinbase.DeveloperPlatform.Path.Data.Query.Schema { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Data.Query.Schema {
    public func get(
        database: CoinbaseDeveloperPlatformContracts2.Data.Query.Schema.Request.GetQuery.Database? = nil,
        table: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.OnchainDataSchemaResponse {
        try await self.contract.data.query.schema.get(CoinbaseDeveloperPlatformContracts2.Data.Query.Schema.Request.GetQuery(database: database, table: table))
    }
}
