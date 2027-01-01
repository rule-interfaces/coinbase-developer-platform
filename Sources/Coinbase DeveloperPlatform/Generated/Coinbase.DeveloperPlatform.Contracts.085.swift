import Coinbase_DeveloperPlatform_Contracts_2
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
        vaultId: String? = nil,
        amount: String? = nil,
        receiver: String? = nil,
        maxSlippageBps: Int64? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EoaVaultDepositResponse {
        try await self.contract.evm.accounts.lend.deposit.create(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Deposit.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Deposit.Request.Create(vaultId: vaultId, amount: amount, receiver: receiver, maxSlippageBps: maxSlippageBps)
        )
    }
}
