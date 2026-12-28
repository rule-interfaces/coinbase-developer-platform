public import Coinbase_DeveloperPlatform_Contracts_3
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct PaymentMethods: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var paymentMethods: Coinbase.DeveloperPlatform.Path.PaymentMethods { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentMethods {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts3.PaymentMethods.Reply.List {
        try await self.contract.paymentMethods.list(CoinbaseDeveloperPlatformContracts3.PaymentMethods.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }
}
