public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path {
    public struct PaymentSessions: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var paymentSessions: Coinbase.DeveloperPlatform.Path.PaymentSessions { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSessions {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.PaymentSessions.Reply.List {
        try await self.contract.paymentSessions.list(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        amount: String,
        asset: String,
        target: Coinbase.DeveloperPlatform.PaymentSessionTarget,
        expiries: Coinbase.DeveloperPlatform.PaymentExpiries? = nil,
        redirect: Coinbase.DeveloperPlatform.PaymentRedirect? = nil,
        autoCapture: Bool? = nil,
        externalReferenceId: String? = nil,
        customerDisplay: Coinbase.DeveloperPlatform.CustomerDisplay? = nil,
        metadata: [String: String]? = nil,
        compliance: Coinbase.DeveloperPlatform.PaymentSessionCompliance? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.PaymentSession {
        try await self.contract.paymentSessions.create(
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.Create(
                amount: amount,
                asset: asset,
                target: target,
                expiries: expiries,
                redirect: redirect,
                autoCapture: autoCapture,
                externalReferenceId: externalReferenceId,
                customerDisplay: customerDisplay,
                metadata: metadata,
                compliance: compliance
            )
        )
    }
}
