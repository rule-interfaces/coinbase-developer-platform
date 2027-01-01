import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct Mandate: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let mandateId: String
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public func mandate(_ mandateId: String) -> Coinbase.DeveloperPlatform.Path.Mandate { .init(contract: contract, mandateId: mandateId) }
}

extension Coinbase.DeveloperPlatform.Path.Mandate {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Mandate { try await self.contract.mandates.get(mandateId: self.mandateId) }

    public func cancel(reason: String? = nil, xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Mandate {
        try await self.contract.mandates.cancel(
            mandateId: self.mandateId,
            CoinbaseDeveloperPlatformContracts1.Mandates.Request.CancelHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.Mandates.Request.Cancel(reason: reason)
        )
    }
}
