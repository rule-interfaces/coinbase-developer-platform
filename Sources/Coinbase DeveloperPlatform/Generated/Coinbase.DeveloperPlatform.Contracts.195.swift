public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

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
        _ headers: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Refund {
        try await self.contract.paymentSessions.refunds.create(paymentSessionId: self.paymentSessionId, headers, request)
    }
}
