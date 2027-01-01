public import Coder
import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3986

extension Coinbase.DeveloperPlatform.Path.Acceptance {
    public struct TopUpLinks: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Acceptance {
    public var topUpLinks: Coinbase.DeveloperPlatform.Path.Acceptance.TopUpLinks { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Acceptance.TopUpLinks {
    public func create(
        topUpAmount: String,
        orderTotalAmount: String? = nil,
        redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        customerDisplay: Coinbase.DeveloperPlatform.TopUpCustomerDisplayInput? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.TopUpLink {
        try await self.contract.acceptance.topUpLinks.create(
            CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.Create(
                topUpAmount: topUpAmount,
                orderTotalAmount: orderTotalAmount,
                redirectUrl: redirectUrl,
                customerDisplay: customerDisplay
            )
        )
    }
}
