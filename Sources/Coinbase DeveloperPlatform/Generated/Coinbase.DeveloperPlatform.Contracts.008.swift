public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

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
        _ headers: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.PaymentSession {
        try await self.contract.paymentSessions.create(headers, request)
    }
}
