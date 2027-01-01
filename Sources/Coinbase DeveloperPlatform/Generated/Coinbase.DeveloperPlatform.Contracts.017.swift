public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path.EndUsers {
    public struct Import: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.EndUsers {
    public var `import`: Coinbase.DeveloperPlatform.Path.EndUsers.Import { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.EndUsers.Import {
    public func create(
        userId: String,
        authenticationMethods: [Coinbase.DeveloperPlatform.AuthenticationMethod],
        encryptedPrivateKey: String,
        keyType: CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.Create.KeyType,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EndUser {
        try await self.contract.endUsers.`import`.create(
            CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.Create(userId: userId, authenticationMethods: authenticationMethods, encryptedPrivateKey: encryptedPrivateKey, keyType: keyType)
        )
    }
}
