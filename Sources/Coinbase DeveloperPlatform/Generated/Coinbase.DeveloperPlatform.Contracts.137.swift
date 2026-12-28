import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Data.Query {
    public struct Grammar: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Data.Query {
    public var grammar: Coinbase.DeveloperPlatform.Path.Data.Query.Grammar { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Data.Query.Grammar {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> String { try await self.contract.data.query.grammar.get() }
}
