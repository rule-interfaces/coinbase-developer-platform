public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.X402 {
    public struct Verify: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.X402 {
    public var verify: Coinbase.DeveloperPlatform.Path.X402.Verify { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.X402.Verify {
    public func create(
        x402Version: Int64,
        paymentPayload: Coinbase.DeveloperPlatform.X402PaymentPayload,
        paymentRequirements: Coinbase.DeveloperPlatform.X402PaymentRequirements
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.X402.Verify.Reply.Create {
        try await self.contract.x402.verify.create(
            CoinbaseDeveloperPlatformContracts2.X402.Verify.Request.Create(x402Version: x402Version, paymentPayload: paymentPayload, paymentRequirements: paymentRequirements)
        )
    }
}
