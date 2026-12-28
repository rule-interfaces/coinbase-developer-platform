public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Mandate {
    public struct Revocations: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let mandateId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Mandate {
    public var revocations: Coinbase.DeveloperPlatform.Path.Mandate.Revocations { .init(contract: contract, mandateId: mandateId) }
}

extension Coinbase.DeveloperPlatform.Path.Mandate.Revocations {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Reply.List {
        try await self.contract.mandates.revocations.list(
            mandateId: self.mandateId,
            CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}
