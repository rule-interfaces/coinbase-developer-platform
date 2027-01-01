public import Coder
public import Coinbase_DeveloperPlatform_Contracts_1
public import IETF_RFC_3986
public import JSON

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address {
    public struct BorrowPositions: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
        package let address: String
    }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address {
    public var borrowPositions: Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.BorrowPositions { .init(contract: contract, userId: userId, address: address) }
}

extension Coinbase.DeveloperPlatform.Path.EmbeddedWalletApi.User.Evm.Address.BorrowPositions {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        projectId: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Reply.List {
        try await self.contract.embeddedWalletApi.endUsers.evm.smartAccounts.borrowPositions.list(
            userId: self.userId,
            address: self.address,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, projectId: projectId)
        )
    }

    public func create(
        borrowProductId: String,
        collateralAmount: String,
        loanAmount: String,
        walletSecretId: String,
        useCdpPaymaster: Bool,
        projectId: String? = nil,
        paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        paymasterContext: JSON? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation {
        try await self.contract.embeddedWalletApi.endUsers.evm.smartAccounts.borrowPositions.create(
            userId: self.userId,
            address: self.address,
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Request.CreateQuery(projectId: projectId),
            CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Request.Create(
                borrowProductId: borrowProductId,
                collateralAmount: collateralAmount,
                loanAmount: loanAmount,
                walletSecretId: walletSecretId,
                useCdpPaymaster: useCdpPaymaster,
                paymasterUrl: paymasterUrl,
                paymasterContext: paymasterContext
            )
        )
    }
}
