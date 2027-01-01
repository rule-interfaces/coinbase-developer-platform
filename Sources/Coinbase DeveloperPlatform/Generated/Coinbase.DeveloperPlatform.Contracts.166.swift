public import Coder
public import Coinbase_DeveloperPlatform_Contracts_2
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public struct Orders: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Onramp {
    public var orders: Coinbase.DeveloperPlatform.Path.Onramp.Orders { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Onramp.Orders {
    public func create(
        destinationAddress: String,
        destinationNetwork: String,
        partnerUserRef: String,
        paymentCurrency: String,
        paymentMethod: CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.Create.PaymentMethod,
        purchaseCurrency: String,
        agreementAcceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        email: String? = nil,
        isQuote: Bool? = nil,
        partnerOrderRef: String? = nil,
        paymentAmount: String? = nil,
        phoneNumber: String? = nil,
        phoneNumberVerifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        smsVerificationId: String? = nil,
        emailVerificationId: String? = nil,
        purchaseAmount: String? = nil,
        clientIp: String? = nil,
        domain: String? = nil,
        locale: String? = nil,
        userAuthToken: String? = nil,
        xOnrampPartnerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Reply.Create {
        try await self.contract.onramp.orders.create(
            CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.CreateHeaders(xOnrampPartnerId: xOnrampPartnerId),
            CoinbaseDeveloperPlatformContracts2.Onramp.Orders.Request.Create(
                destinationAddress: destinationAddress,
                destinationNetwork: destinationNetwork,
                partnerUserRef: partnerUserRef,
                paymentCurrency: paymentCurrency,
                paymentMethod: paymentMethod,
                purchaseCurrency: purchaseCurrency,
                agreementAcceptedAt: agreementAcceptedAt,
                email: email,
                isQuote: isQuote,
                partnerOrderRef: partnerOrderRef,
                paymentAmount: paymentAmount,
                phoneNumber: phoneNumber,
                phoneNumberVerifiedAt: phoneNumberVerifiedAt,
                smsVerificationId: smsVerificationId,
                emailVerificationId: emailVerificationId,
                purchaseAmount: purchaseAmount,
                clientIp: clientIp,
                domain: domain,
                locale: locale,
                userAuthToken: userAuthToken
            )
        )
    }
}
