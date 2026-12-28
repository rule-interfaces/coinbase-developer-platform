public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations {
    public struct CoinbaseStep: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let paymentSessionId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations {
    public var coinbase: Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations.CoinbaseStep { .init(contract: contract, paymentSessionId: paymentSessionId) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations.CoinbaseStep {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Authorization {
        try await self.contract.paymentSessions.authorizations.coinbaseValue.create(paymentSessionId: self.paymentSessionId, headers, request)
    }
}
