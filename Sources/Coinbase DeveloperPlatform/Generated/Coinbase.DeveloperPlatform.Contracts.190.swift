public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import HTTP
public import HTTP_Router_Reply

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations {
    public struct X402: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let paymentSessionId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations {
    public var x402: Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations.X402 { .init(contract: contract, paymentSessionId: paymentSessionId) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations.X402 {
    public func create(
        paymentSignature: String? = nil,
        xExternalReferenceId: String? = nil,
        xCustomerDisplayReferenceCode: String? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Authorization {
        try await self.contract.paymentSessions.authorizations.x402.create(
            paymentSessionId: self.paymentSessionId,
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Request.CreateHeaders(
                paymentSignature: paymentSignature,
                xExternalReferenceId: xExternalReferenceId,
                xCustomerDisplayReferenceCode: xCustomerDisplayReferenceCode,
                xIdempotencyKey: xIdempotencyKey
            )
        ).body
    }

    public func createReply(
        paymentSignature: String? = nil,
        xExternalReferenceId: String? = nil,
        xCustomerDisplayReferenceCode: String? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure)
        -> HTTP.Reply.Message<CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Reply.CreateHeaders, Coinbase.DeveloperPlatform.Authorization>
    {
        try await self.contract.paymentSessions.authorizations.x402.create(
            paymentSessionId: self.paymentSessionId,
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Request.CreateHeaders(
                paymentSignature: paymentSignature,
                xExternalReferenceId: xExternalReferenceId,
                xCustomerDisplayReferenceCode: xCustomerDisplayReferenceCode,
                xIdempotencyKey: xIdempotencyKey
            )
        )
    }
}
