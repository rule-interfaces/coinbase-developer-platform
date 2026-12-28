public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Form

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations.Wallet {
    public struct Options: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let paymentSessionId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations.Wallet {
    public var options: Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations.Wallet.Options { .init(contract: contract, paymentSessionId: paymentSessionId) }
}

extension Coinbase.DeveloperPlatform.Path.PaymentSession.Authorizations.Wallet.Options {
    public func get(
        addresses: Coinbase.DeveloperPlatform.Joined<String>,
        network: CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options.Request.GetQuery.Network? = nil,
        asset: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WalletAuthorizationOptionsResponse {
        try await self.contract.paymentSessions.authorizations.wallet.options.get(
            paymentSessionId: self.paymentSessionId,
            CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options.Request.GetQuery(addresses: addresses, network: network, asset: asset)
        )
    }
}
