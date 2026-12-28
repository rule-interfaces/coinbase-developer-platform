public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.X402 {
    public struct Settle: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.X402 {
    public var settle: Coinbase.DeveloperPlatform.Path.X402.Settle { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.X402.Settle {
    public func create(
        x402Version: Int64,
        paymentPayload: Coinbase.DeveloperPlatform.X402PaymentPayload,
        paymentRequirements: Coinbase.DeveloperPlatform.X402PaymentRequirements
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.X402.Settle.Reply.Create {
        try await self.contract.x402.settle.create(
            CoinbaseDeveloperPlatformContracts2.X402.Settle.Request.Create(x402Version: x402Version, paymentPayload: paymentPayload, paymentRequirements: paymentRequirements)
        )
    }
}
