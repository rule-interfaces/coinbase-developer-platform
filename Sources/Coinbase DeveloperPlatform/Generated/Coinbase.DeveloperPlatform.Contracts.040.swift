public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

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
        _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit.Request.CreateQuery,
        _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SmartAccountVaultDepositResponse {
        try await self.contract.embeddedWalletApi.endUsers.evm.smartAccounts.lend.deposit.create(userId: self.userId, address: self.address, query, request)
    }
}
