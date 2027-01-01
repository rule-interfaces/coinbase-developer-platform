import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Item.Lend {
    public struct Deposit: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Item.Lend {
    public var deposit: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Item.Lend.Deposit { .init(contract: contract, userId: userId, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Item.Lend.Deposit {
    public func create(
        projectId: String? = nil,
        vaultId: String? = nil,
        amount: String? = nil,
        receiver: String? = nil,
        walletSecretId: String? = nil,
        maxSlippageBps: Int64? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EoaVaultDepositResponse {
        try await self.contract.embeddedWalletApi.endUsers.evm.lend.deposit.create(
            userId: self.userId,
            address: self.address,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Deposit.Request.CreateQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Deposit.Request.Create(
                vaultId: vaultId,
                amount: amount,
                receiver: receiver,
                walletSecretId: walletSecretId,
                maxSlippageBps: maxSlippageBps
            )
        )
    }
}
