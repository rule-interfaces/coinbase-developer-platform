import Coinbase_DeveloperPlatform_Contracts_1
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
        optionId: String,
        signedPayloads: [Coinbase.DeveloperPlatform.OnchainSignedPayload],
        metadata: [String: String]? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Approval {
        try await self.contract.mandates.approvals.wallet.create(
            mandateId: self.mandateId,
            CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Request.Create(optionId: optionId, signedPayloads: signedPayloads, metadata: metadata)
        )
    }
}
