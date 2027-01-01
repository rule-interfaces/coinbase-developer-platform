import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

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
        optionId: String,
        signedPayloads: [Coinbase.DeveloperPlatform.OnchainSignedPayload],
        metadata: [String: String]? = nil,
        customerDisplay: Coinbase.DeveloperPlatform.OperationCustomerDisplay? = nil,
        externalReferenceId: String? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Authorization {
        try await self.contract.paymentSessions.authorizations.wallet.create(
            paymentSessionId: self.paymentSessionId,
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Request.Create(
                optionId: optionId,
                signedPayloads: signedPayloads,
                metadata: metadata,
                customerDisplay: customerDisplay,
                externalReferenceId: externalReferenceId
            )
        )
    }
}
