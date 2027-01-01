import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct PaymentSession: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let paymentSessionId: String
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public func paymentSession(_ paymentSessionId: String) -> Coinbase.DeveloperPlatform.Path.PaymentSession { .init(contract: contract, paymentSessionId: paymentSessionId) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.PaymentSession {
        try await self.contract.paymentSessions.get(paymentSessionId: self.paymentSessionId)
    }

    public func cancel(cancellationReason: String? = nil, xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.PaymentSession {
        try await self.contract.paymentSessions.cancel(
            paymentSessionId: self.paymentSessionId,
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.CancelHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.Cancel(cancellationReason: cancellationReason)
        )
    }
}
