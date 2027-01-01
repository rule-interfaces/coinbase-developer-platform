import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Mandate.Revocations {
    public struct Wallet: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let mandateId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Mandate.Revocations {
    public var wallet: Coinbase.DeveloperPlatform.Path.Mandate.Revocations.Wallet { .init(contract: contract, mandateId: mandateId) }
}

extension Coinbase.DeveloperPlatform.Path.Mandate.Revocations.Wallet {
    public func create(
        optionId: String,
        signedPayloads: [Coinbase.DeveloperPlatform.OnchainSignedPayload],
        reason: String? = nil,
        metadata: [String: String]? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Revocation {
        try await self.contract.mandates.revocations.wallet.create(
            mandateId: self.mandateId,
            CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Wallet.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Wallet.Request.Create(optionId: optionId, signedPayloads: signedPayloads, reason: reason, metadata: metadata)
        )
    }
}
