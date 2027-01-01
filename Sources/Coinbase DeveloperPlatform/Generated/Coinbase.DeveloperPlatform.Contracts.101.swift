public import Coder
import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3986
public import JSON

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
        vaultId: String? = nil,
        amount: String? = nil,
        receiver: String? = nil,
        useCdpPaymaster: Bool? = nil,
        paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        paymasterContext: JSON? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SmartAccountVaultDepositResponse {
        try await self.contract.evm.smartAccounts.lend.deposit.create(
            address: self.address,
            CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Deposit.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Deposit.Request.Create(
                vaultId: vaultId,
                amount: amount,
                receiver: receiver,
                useCdpPaymaster: useCdpPaymaster,
                paymasterUrl: paymasterUrl,
                paymasterContext: paymasterContext
            )
        )
    }
}
