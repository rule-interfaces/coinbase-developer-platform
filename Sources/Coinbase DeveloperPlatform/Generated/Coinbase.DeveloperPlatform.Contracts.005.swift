public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Customers {
    public struct Requirements: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Customers {
    public var requirements: Coinbase.DeveloperPlatform.Path.Customers.Requirements { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Customers.Requirements {
    public func get(
        capabilities: [CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request.GetQuery.Capabilities],
        countryCode: String? = nil,
        citizenship: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> [String: Coinbase.DeveloperPlatform.Requirement] {
        try await self.contract.customers.requirements.get(
            CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request.GetQuery(capabilities: capabilities, countryCode: countryCode, citizenship: citizenship)
        )
    }
}
