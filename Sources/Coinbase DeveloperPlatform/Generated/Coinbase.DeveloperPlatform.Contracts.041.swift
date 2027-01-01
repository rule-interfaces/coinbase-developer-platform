public import Coder
import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3986
public import JSON

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.Lend {
    public struct Withdraw: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.Lend {
    public var withdraw: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.Lend.Withdraw { .init(contract: contract, userId: userId, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.Lend.Withdraw {
    public func create(
        vaultId: String,
        projectId: String? = nil,
        amount: String? = nil,
        withdrawAll: Bool? = nil,
        receiver: String? = nil,
        maxSlippageBps: Int64? = nil,
        walletSecretId: String? = nil,
        useCdpPaymaster: Bool? = nil,
        paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        paymasterContext: JSON? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SmartAccountVaultWithdrawResponse {
        try await self.contract.embeddedWalletApi.endUsers.evm.smartAccounts.lend.withdraw.create(
            userId: self.userId,
            address: self.address,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw.Request.CreateQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw.Request.Create(
                vaultId: vaultId,
                amount: amount,
                withdrawAll: withdrawAll,
                receiver: receiver,
                maxSlippageBps: maxSlippageBps,
                walletSecretId: walletSecretId,
                useCdpPaymaster: useCdpPaymaster,
                paymasterUrl: paymasterUrl,
                paymasterContext: paymasterContext
            )
        )
    }
}
