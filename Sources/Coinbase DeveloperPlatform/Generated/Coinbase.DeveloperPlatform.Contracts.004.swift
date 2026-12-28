public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct Customers: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var customers: Coinbase.DeveloperPlatform.Path.Customers { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Customers {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Customers.Reply.List {
        try await self.contract.customers.list(CoinbaseDeveloperPlatformContracts1.Customers.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts1.Customers.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.Customers.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Customer {
        try await self.contract.customers.create(headers, request)
    }
}
