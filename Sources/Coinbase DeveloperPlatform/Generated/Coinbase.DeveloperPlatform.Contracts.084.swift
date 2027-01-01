import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Lend {
    public struct RedeemFees: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Lend {
    public var redeemFees: Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Lend.RedeemFees { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Lend.RedeemFees {
    public func create(
        vaultId: String,
        maxSlippageBps: Int64? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EoaVaultRedeemFeesResponse {
        try await self.contract.evm.accounts.lend.redeemFees.create(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.RedeemFees.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.RedeemFees.Request.Create(vaultId: vaultId, maxSlippageBps: maxSlippageBps)
        )
    }
}
