public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.X402 {
    public struct Supported: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.X402 {
    public var supported: Coinbase.DeveloperPlatform.Path.X402.Supported { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.X402.Supported {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.X402.Supported.Reply.Get { try await self.contract.x402.supported.get() }
}
