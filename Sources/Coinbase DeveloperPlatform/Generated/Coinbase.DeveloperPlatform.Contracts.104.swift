public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm {
    public struct Swaps: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm {
    public var swaps: Coinbase.DeveloperPlatform.Path.Evm.Swaps { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Swaps {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.CreateSwapQuoteResponseWrapper {
        try await self.contract.evm.swaps.create(headers, request)
    }
}
