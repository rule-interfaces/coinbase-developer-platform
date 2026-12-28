import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Mandate {
    public struct Approval: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let mandateId: String
        package let approvalId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Mandate {
    public func approval(_ approvalId: String) -> Coinbase.DeveloperPlatform.Path.Mandate.Approval { .init(contract: contract, mandateId: mandateId, approvalId: approvalId) }
}

extension Coinbase.DeveloperPlatform.Path.Mandate.Approval {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Approval {
        try await self.contract.mandates.approvals.get(mandateId: self.mandateId, approvalId: self.approvalId)
    }
}
