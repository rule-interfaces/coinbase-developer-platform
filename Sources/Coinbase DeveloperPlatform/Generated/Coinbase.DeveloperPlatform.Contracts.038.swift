public import Coder
import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types
public import IETF_RFC_3986
public import JSON

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.BorrowPositions {
    public struct Close: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.BorrowPositions {
    public var close: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.BorrowPositions.Close { .init(contract: contract, userId: userId, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.BorrowPositions.Close {
    public func create(
        borrowProductId: String,
        walletSecretId: String,
        useCdpPaymaster: Bool,
        projectId: String? = nil,
        paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        paymasterContext: JSON? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation {
        try await self.contract.embeddedWalletApi.endUsers.evm.smartAccounts.borrowPositions.close.create(
            userId: self.userId,
            address: self.address,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Close.Request.CreateQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Close.Request.Create(
                borrowProductId: borrowProductId,
                walletSecretId: walletSecretId,
                useCdpPaymaster: useCdpPaymaster,
                paymasterUrl: paymasterUrl,
                paymasterContext: paymasterContext
            )
        )
    }
}
