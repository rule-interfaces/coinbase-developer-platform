public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public struct Limits: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public var limits: Coinbase.DeveloperPlatform.Path.Onramp.Limits { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Limits {
    public func create(
        paymentMethodType: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request.Create.PaymentMethodType,
        userId: String
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Reply.Create {
        try await self.contract.onramp.limits.create(CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Request.Create(paymentMethodType: paymentMethodType, userId: userId))
    }
}
