import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Mandate {
    public struct Revocation: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let mandateId: String
        package let revocationId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Mandate {
    public func revocation(_ revocationId: String) -> Coinbase.DeveloperPlatform.Path.Mandate.Revocation { .init(contract: contract, mandateId: mandateId, revocationId: revocationId) }
}

extension Coinbase.DeveloperPlatform.Path.Mandate.Revocation {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Revocation {
        try await self.contract.mandates.revocations.get(mandateId: self.mandateId, revocationId: self.revocationId)
    }
}
