public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Mandate {
    public struct Approvals: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let mandateId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Mandate {
    public var approvals: Coinbase.DeveloperPlatform.Path.Mandate.Approvals { .init(contract: contract, mandateId: mandateId) }
}

extension Coinbase.DeveloperPlatform.Path.Mandate.Approvals {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Reply.List {
        try await self.contract.mandates.approvals.list(mandateId: self.mandateId, CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }
}
