public import Coinbase_DeveloperPlatform_Contracts_1
public import JSON

extension Coinbase.DeveloperPlatform.Path {
    public struct User: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let userId: String
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public func user(_ userId: String) -> Coinbase.DeveloperPlatform.Path.User { .init(contract: contract, userId: userId) }
}

extension Coinbase.DeveloperPlatform.Path.User {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EndUser { try await self.contract.endUsers.get(userId: self.userId) }

    public func evm(
        _ headers: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.EvmHeaders,
        _ request: JSON
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EndUsers.Reply.Evm {
        try await self.contract.endUsers.evm(userId: self.userId, headers, request)
    }

    public func evmSmartAccount(
        enableSpendPermissions: Bool? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EndUsers.Reply.EvmSmartAccount {
        try await self.contract.endUsers.evmSmartAccount(
            userId: self.userId,
            CoinbaseDeveloperPlatformContracts1.EndUsers.Request.EvmSmartAccountHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.EndUsers.Request.EvmSmartAccount(enableSpendPermissions: enableSpendPermissions)
        )
    }

    public func solana(
        _ headers: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.SolanaHeaders,
        _ request: JSON
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EndUsers.Reply.Solana {
        try await self.contract.endUsers.solana(userId: self.userId, headers, request)
    }
}
