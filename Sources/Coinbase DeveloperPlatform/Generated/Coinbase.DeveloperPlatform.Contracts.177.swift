public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public struct Order: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let orderId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public func order(_ orderId: String) -> Coinbase.DeveloperPlatform.Path.Onramp.Order { .init(contract: contract, orderId: orderId) }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Order {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Reply.Get {
        try await self.contract.onramp.orders.get(orderId: self.orderId)
    }
}
