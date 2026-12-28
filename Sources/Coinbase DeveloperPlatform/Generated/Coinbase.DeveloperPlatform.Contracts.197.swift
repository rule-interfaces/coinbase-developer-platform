import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.PaymentSession {
    public struct Capture: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let paymentSessionId: String
        package let captureId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession {
    public func capture(_ captureId: String) -> Coinbase.DeveloperPlatform.Path.PaymentSession.Capture { .init(contract: contract, paymentSessionId: paymentSessionId, captureId: captureId) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Capture {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Capture {
        try await self.contract.paymentSessions.captures.get(paymentSessionId: self.paymentSessionId, captureId: self.captureId)
    }
}
