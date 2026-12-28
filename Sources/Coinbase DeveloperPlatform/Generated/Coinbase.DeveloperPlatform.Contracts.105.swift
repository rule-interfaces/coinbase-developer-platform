public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.Swaps {
    public struct Quote: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Swaps {
    public var quote: Coinbase.DeveloperPlatform.Path.Evm.Swaps.Quote { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Swaps.Quote {
    public func get(
        network: CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote.Request.GetQuery.Network,
        toToken: String,
        fromToken: String,
        fromAmount: String,
        taker: String,
        signerAddress: String? = nil,
        gasPrice: String? = nil,
        slippageBps: Int64? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.GetSwapPriceResponseWrapper {
        try await self.contract.evm.swaps.quote.get(
            CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote.Request.GetQuery(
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
