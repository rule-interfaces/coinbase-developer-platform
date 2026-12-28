import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address {
    public struct UserOperation: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
        package let userOpHash: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address {
    public func userOperation(_ userOpHash: String) -> Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.UserOperation {
        .init(contract: contract, userId: userId, address: address, userOpHash: userOpHash)
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.UserOperation {
    public func get(projectId: String? = nil) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation {
        try await self.contract.embeddedWalletApi.endUsers.evm.smartAccounts.userOperations.get(
            userId: self.userId,
            address: self.address,
            userOpHash: self.userOpHash,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.UserOperations.Request.GetQuery(projectId: projectId)
        )
    }
}
