import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.PaymentSession {
    public struct Void: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let paymentSessionId: String
        package let voidId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession {
    public func void(_ voidId: String) -> Coinbase.DeveloperPlatform.Path.PaymentSession.Void { .init(contract: contract, paymentSessionId: paymentSessionId, voidId: voidId) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Void {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Void {
        try await self.contract.paymentSessions.voids.get(paymentSessionId: self.paymentSessionId, voidId: self.voidId)
    }
}
