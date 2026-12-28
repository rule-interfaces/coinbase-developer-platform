public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public struct Orders: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public var orders: Coinbase.DeveloperPlatform.Path.Onramp.Orders { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Orders {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Reply.Create {
        try await self.contract.onramp.orders.create(headers, request)
    }
}
