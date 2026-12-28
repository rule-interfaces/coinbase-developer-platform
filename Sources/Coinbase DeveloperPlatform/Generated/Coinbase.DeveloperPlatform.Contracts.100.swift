public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1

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
        _ headers: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.RedeemFees.Request.CreateHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.RedeemFees.Request.Create
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SmartAccountVaultRedeemFeesResponse {
        try await self.contract.evm.smartAccounts.lend.redeemFees.create(address: self.address, headers, request)
    }
}
