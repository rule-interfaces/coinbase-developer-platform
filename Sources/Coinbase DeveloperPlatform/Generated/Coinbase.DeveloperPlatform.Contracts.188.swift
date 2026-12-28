public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations {
    public struct Wallet: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let paymentSessionId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations {
    public var wallet: Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations.Wallet { .init(contract: contract, paymentSessionId: paymentSessionId) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations.Wallet {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Authorization {
        try await self.contract.paymentSessions.authorizations.wallet.create(paymentSessionId: self.paymentSessionId, headers, request)
    }
}
