public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Form

extension Coinbase.DeveloperPlatform.Path.Mandate.Approvals.Wallet {
    public struct Options: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let mandateId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Mandate.Approvals.Wallet {
    public var options: Coinbase.DeveloperPlatform.Path.Mandate.Approvals.Wallet.Options { .init(contract: contract, mandateId: mandateId) }
}

extension Coinbase.DeveloperPlatform.Path.Mandate.Approvals.Wallet.Options {
    public func get(
        addresses: Coinbase.DeveloperPlatform.Joined<String>,
        network: CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Options.Request.GetQuery.Network? = nil,
        asset: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WalletMandateApprovalOptionsResponse {
        try await self.contract.mandates.approvals.wallet.options.get(
            mandateId: self.mandateId,
            CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Options.Request.GetQuery(addresses: addresses, network: network, asset: asset)
        )
    }
}
