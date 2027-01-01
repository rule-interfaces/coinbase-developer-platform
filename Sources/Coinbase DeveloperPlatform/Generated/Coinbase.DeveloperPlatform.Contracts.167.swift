public import Coder
public import Coinbase_DeveloperPlatform_Contracts_2
public import IETF_RFC_3986
public import IETF_RFC_9562

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public struct Sessions: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public var sessions: Coinbase.DeveloperPlatform.Path.Onramp.Sessions { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Sessions {
    public func create(
        purchaseCurrency: String,
        destinationNetwork: String,
        destinationAddress: String,
        paymentAmount: String? = nil,
        purchaseAmount: String? = nil,
        paymentCurrency: String? = nil,
        paymentMethod: CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.Create.PaymentMethod? = nil,
        country: String? = nil,
        subdivision: String? = nil,
        redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        clientIp: String? = nil,
        partnerUserRef: String? = nil,
        xOnrampPartnerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Reply.Create {
        try await self.contract.onramp.sessions.create(
            CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.CreateHeaders(xOnrampPartnerId: xOnrampPartnerId),
            CoinbaseDeveloperPlatformContracts2.Onramp.Sessions.Request.Create(
                purchaseCurrency: purchaseCurrency,
                destinationNetwork: destinationNetwork,
                destinationAddress: destinationAddress,
                paymentAmount: paymentAmount,
                purchaseAmount: purchaseAmount,
                paymentCurrency: paymentCurrency,
                paymentMethod: paymentMethod,
                country: country,
                subdivision: subdivision,
                redirectUrl: redirectUrl,
                clientIp: clientIp,
                partnerUserRef: partnerUserRef
            )
        )
    }
}
