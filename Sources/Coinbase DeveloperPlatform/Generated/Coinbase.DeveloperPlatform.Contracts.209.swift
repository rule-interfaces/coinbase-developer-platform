import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct Disbursement: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let disbursementId: String
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public func disbursement(_ disbursementId: String) -> Coinbase.DeveloperPlatform.Path.Disbursement { .init(contract: contract, disbursementId: disbursementId) }
}

extension Coinbase.DeveloperPlatform.Path.Disbursement {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Disbursement { try await self.contract.disbursements.get(disbursementId: self.disbursementId) }
}
