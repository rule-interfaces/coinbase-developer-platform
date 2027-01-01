import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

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
        mandateId: String,
        metadata: [String: String]? = nil,
        customerDisplay: Coinbase.DeveloperPlatform.OperationCustomerDisplay? = nil,
        externalReferenceId: String? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Authorization {
        try await self.contract.paymentSessions.authorizations.mandate.create(
            paymentSessionId: self.paymentSessionId,
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Request.Create(
                mandateId: mandateId,
                metadata: metadata,
                customerDisplay: customerDisplay,
                externalReferenceId: externalReferenceId
            )
        )
    }
}
