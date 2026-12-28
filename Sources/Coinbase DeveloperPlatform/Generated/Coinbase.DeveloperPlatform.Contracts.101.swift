public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.Lend {
    public struct Deposit: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.Lend {
    public var deposit: Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.Lend.Deposit { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.Lend.Deposit {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Deposit.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Deposit.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SmartAccountVaultDepositResponse {
        try await self.contract.evm.smartAccounts.lend.deposit.create(address: self.address, headers, request)
    }
}
