public import Coinbase_DeveloperPlatform_Contracts_2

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
        network: CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.Create.Network,
        toToken: String,
        fromToken: String,
        fromAmount: String,
        taker: String,
        signerAddress: String? = nil,
        gasPrice: String? = nil,
        slippageBps: Int64? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.CreateSwapQuoteResponseWrapper {
        try await self.contract.evm.swaps.create(
            CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Request.Create(
                network: network,
                toToken: toToken,
                fromToken: fromToken,
                fromAmount: fromAmount,
                taker: taker,
                signerAddress: signerAddress,
                gasPrice: gasPrice,
                slippageBps: slippageBps
            )
        )
    }
}
