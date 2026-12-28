public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Lend {
    public struct Deposit: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Lend {
    public var deposit: Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Lend.Deposit { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Accounts.Item.Lend.Deposit {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Deposit.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Deposit.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EoaVaultDepositResponse {
        try await self.contract.evm.accounts.lend.deposit.create(address: self.address, headers, request)
    }
}
