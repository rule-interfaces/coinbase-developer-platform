public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.Lend {
    public struct Withdraw: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.Lend {
    public var withdraw: Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.Lend.Withdraw { .init(contract: contract, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.Evm.SmartAccounts.Item.Lend.Withdraw {
    public func create(
        _ headers: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SmartAccountVaultWithdrawResponse {
        try await self.contract.evm.smartAccounts.lend.withdraw.create(address: self.address, headers, request)
    }
}
