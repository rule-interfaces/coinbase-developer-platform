import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Mandate.Revocations.Wallet {
    public struct Options: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let mandateId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Mandate.Revocations.Wallet {
    public var options: Coinbase.DeveloperPlatform.Path.Mandate.Revocations.Wallet.Options { .init(contract: contract, mandateId: mandateId) }
}

extension Coinbase.DeveloperPlatform.Path.Mandate.Revocations.Wallet.Options {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WalletMandateRevocationOptionsResponse {
        try await self.contract.mandates.revocations.wallet.options.get(mandateId: self.mandateId)
    }
}
