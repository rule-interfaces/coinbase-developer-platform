import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.PaymentSession {
    public struct Authorization: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let paymentSessionId: String
        package let authorizationId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession {
    public func authorization(_ authorizationId: String) -> Coinbase.DeveloperPlatform.Path.PaymentSession.Authorization {
        .init(contract: contract, paymentSessionId: paymentSessionId, authorizationId: authorizationId)
    }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorization {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Authorization {
        try await self.contract.paymentSessions.authorizations.get(paymentSessionId: self.paymentSessionId, authorizationId: self.authorizationId)
    }
}
