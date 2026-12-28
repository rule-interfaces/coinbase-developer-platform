public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path {
    public struct Transfer: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let transferId: String
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public func transfer(_ transferId: String) -> Coinbase.DeveloperPlatform.Path.Transfer { .init(contract: contract, transferId: transferId) }
}

extension Coinbase.DeveloperPlatform.Path.Transfer {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Transfer { try await self.contract.transfers.get(transferId: self.transferId) }

    public func execute(xIdempotencyKey: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Transfer {
        try await self.contract.transfers.execute(transferId: self.transferId, CoinbaseDeveloperPlatformContracts1.Transfers.Request.ExecuteHeaders(xIdempotencyKey: xIdempotencyKey))
    }

    public func travelRule(
        _ headers: CoinbaseDeveloperPlatformContracts1.Transfers.Request.TravelRuleHeaders,
        _ request: CoinbaseDeveloperPlatformContracts1.Transfers.Request.TravelRule
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.DepositTravelRuleResponse {
        try await self.contract.transfers.travelRule(transferId: self.transferId, headers, request)
    }
}
