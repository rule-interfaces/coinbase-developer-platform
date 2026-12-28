import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.PaymentSession {
    public struct Refund: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let paymentSessionId: String
        package let refundId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession {
    public func refund(_ refundId: String) -> Coinbase.DeveloperPlatform.Path.PaymentSession.Refund { .init(contract: contract, paymentSessionId: paymentSessionId, refundId: refundId) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Refund {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Refund {
        try await self.contract.paymentSessions.refunds.get(paymentSessionId: self.paymentSessionId, refundId: self.refundId)
    }
}
