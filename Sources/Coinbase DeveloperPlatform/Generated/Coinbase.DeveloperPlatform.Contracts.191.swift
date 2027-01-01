public import Coder
import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_9562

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
        cbAuthzId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        metadata: [String: String]? = nil,
        customerDisplay: Coinbase.DeveloperPlatform.OperationCustomerDisplay? = nil,
        externalReferenceId: String? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Authorization {
        try await self.contract.paymentSessions.authorizations.coinbaseValue.create(
            paymentSessionId: self.paymentSessionId,
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Request.CreateHeaders(cbAuthzId: cbAuthzId, xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Request.Create(
                metadata: metadata,
                customerDisplay: customerDisplay,
                externalReferenceId: externalReferenceId
            )
        )
    }
}
