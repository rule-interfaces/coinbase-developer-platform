public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.PaymentSession {
    public struct Refunds: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let paymentSessionId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession {
    public var refunds: Coinbase.DeveloperPlatform.Path.PaymentSession.Refunds { .init(contract: contract, paymentSessionId: paymentSessionId) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Refunds {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Reply.List {
        try await self.contract.paymentSessions.refunds.list(
            paymentSessionId: self.paymentSessionId,
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        source: Coinbase.DeveloperPlatform.RefundSource,
        amount: String? = nil,
        reason: String? = nil,
        metadata: [String: String]? = nil,
        externalReferenceId: String? = nil,
        customerDisplay: Coinbase.DeveloperPlatform.OperationCustomerDisplay? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Refund {
        try await self.contract.paymentSessions.refunds.create(
            paymentSessionId: self.paymentSessionId,
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request.Create(
                source: source,
                amount: amount,
                reason: reason,
                metadata: metadata,
                externalReferenceId: externalReferenceId,
                customerDisplay: customerDisplay
            )
        )
    }
}
