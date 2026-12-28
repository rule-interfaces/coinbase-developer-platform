import Coinbase_DeveloperPlatform_Contracts_3
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct PaymentMethod: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let paymentMethodId: String
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public func paymentMethod(_ paymentMethodId: String) -> Coinbase.DeveloperPlatform.Path.PaymentMethod { .init(contract: contract, paymentMethodId: paymentMethodId) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentMethod {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.PaymentMethodsPaymentMethod {
        try await self.contract.paymentMethods.get(paymentMethodId: self.paymentMethodId)
    }
}
