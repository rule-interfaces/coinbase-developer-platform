public import Coder
import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3986
public import JSON

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.Lend {
    public struct Deposit: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.Lend {
    public var deposit: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.Lend.Deposit { .init(contract: contract, userId: userId, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.Lend.Deposit {
    public func create(
        projectId: String? = nil,
        vaultId: String? = nil,
        amount: String? = nil,
        receiver: String? = nil,
        walletSecretId: String? = nil,
        useCdpPaymaster: Bool? = nil,
        paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        paymasterContext: JSON? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SmartAccountVaultDepositResponse {
        try await self.contract.embeddedWalletApi.endUsers.evm.smartAccounts.lend.deposit.create(
            userId: self.userId,
            address: self.address,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit.Request.CreateQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit.Request.Create(
                vaultId: vaultId,
                amount: amount,
                receiver: receiver,
                walletSecretId: walletSecretId,
                useCdpPaymaster: useCdpPaymaster,
                paymasterUrl: paymasterUrl,
                paymasterContext: paymasterContext
            )
        )
    }
}
