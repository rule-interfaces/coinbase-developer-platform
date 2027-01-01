public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.PaymentSession {
    public struct Captures: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let paymentSessionId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession {
    public var captures: Coinbase.DeveloperPlatform.Path.PaymentSession.Captures { .init(contract: contract, paymentSessionId: paymentSessionId) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Captures {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.PaymentSessions.Captures.Reply.List {
        try await self.contract.paymentSessions.captures.list(
            paymentSessionId: self.paymentSessionId,
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Captures.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        finalCapture: Bool,
        amount: String? = nil,
        metadata: [String: String]? = nil,
        externalReferenceId: String? = nil,
        customerDisplay: Coinbase.DeveloperPlatform.OperationCustomerDisplay? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Capture {
        try await self.contract.paymentSessions.captures.create(
            paymentSessionId: self.paymentSessionId,
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Captures.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Captures.Request.Create(
                finalCapture: finalCapture,
                amount: amount,
                metadata: metadata,
                externalReferenceId: externalReferenceId,
                customerDisplay: customerDisplay
            )
        )
    }
}
