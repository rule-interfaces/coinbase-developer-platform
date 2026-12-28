public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Mandate.Approvals {
    public struct Wallet: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let mandateId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Mandate.Approvals {
    public var wallet: Coinbase.DeveloperPlatform.Path.Mandate.Approvals.Wallet { .init(contract: contract, mandateId: mandateId) }
}

extension Coinbase.DeveloperPlatform.Path.Mandate.Approvals.Wallet {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Approval {
        try await self.contract.mandates.approvals.wallet.create(mandateId: self.mandateId, headers, request)
    }
}
