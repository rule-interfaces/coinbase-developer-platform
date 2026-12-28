public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct Customer: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let customerId: String
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public func customer(_ customerId: String) -> Coinbase.DeveloperPlatform.Path.Customer { .init(contract: contract, customerId: customerId) }
}

extension Coinbase.DeveloperPlatform.Path.Customer {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Customer { try await self.contract.customers.get(customerId: self.customerId) }

    public func update(
        _ headers: CoinbaseDeveloperPlatformContracts1.Customers.Request.UpdateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.Customers.Request.Update
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Customer {
        try await self.contract.customers.update(customerId: self.customerId, headers, request)
    }

    public func delete(xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) {
        try await self.contract.customers.delete(customerId: self.customerId, CoinbaseDeveloperPlatformContracts1.Customers.Request.DeleteHeaders(xIdempotencyKey: xIdempotencyKey))
    }
}
