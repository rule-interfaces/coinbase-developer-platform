public import Coder
import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3986
public import JSON

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.Lend {
    public struct RedeemFees: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.Lend {
    public var redeemFees: Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.Lend.RedeemFees { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.Lend.RedeemFees {
    public func create(
        vaultId: String,
        maxSlippageBps: Int64? = nil,
        useCdpPaymaster: Bool? = nil,
        paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        paymasterContext: JSON? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SmartAccountVaultRedeemFeesResponse {
        try await self.contract.evm.smartAccounts.lend.redeemFees.create(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.RedeemFees.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.RedeemFees.Request.Create(
                vaultId: vaultId,
                maxSlippageBps: maxSlippageBps,
                useCdpPaymaster: useCdpPaymaster,
                paymasterUrl: paymasterUrl,
                paymasterContext: paymasterContext
            )
        )
    }
}
