public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.EndUsers {
    public struct Auth: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.EndUsers {
    public var auth: Coinbase.DeveloperPlatform.Path.EndUsers.Auth { .init(contract: contract) }
}
