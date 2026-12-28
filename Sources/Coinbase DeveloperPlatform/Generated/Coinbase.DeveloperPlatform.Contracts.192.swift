public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations {
    public struct Mandate: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let paymentSessionId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations {
    public var mandate: Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations.Mandate { .init(contract: contract, paymentSessionId: paymentSessionId) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations.Mandate {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Authorization {
        try await self.contract.paymentSessions.authorizations.mandate.create(paymentSessionId: self.paymentSessionId, headers, request)
    }
}
