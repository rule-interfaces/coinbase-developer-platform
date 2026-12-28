public import Coder
public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3986

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Sessions {
    public struct Challenges: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Sessions {
    public var challenges: Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Sessions.Challenges { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Mobile.Sessions.Challenges {
    public func create(
        purchaseCurrency: String,
        destinationNetwork: String,
        destinationAddress: String,
        redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        paymentAmount: String? = nil,
        purchaseAmount: String? = nil,
        paymentCurrency: String? = nil,
        paymentMethod: CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges.Request.Create.PaymentMethod? = nil,
        country: String? = nil,
        subdivision: String? = nil,
        clientIp: String? = nil,
        partnerUserRef: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.OnrampMobileChallenge {
        try await self.contract.onramp.mobile.sessions.challenges.create(
            CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges.Request.Create(
                purchaseCurrency: purchaseCurrency,
                destinationNetwork: destinationNetwork,
                destinationAddress: destinationAddress,
                redirectUrl: redirectUrl,
                paymentAmount: paymentAmount,
                purchaseAmount: purchaseAmount,
                paymentCurrency: paymentCurrency,
                paymentMethod: paymentMethod,
                country: country,
                subdivision: subdivision,
                clientIp: clientIp,
                partnerUserRef: partnerUserRef
            )
        )
    }
}
