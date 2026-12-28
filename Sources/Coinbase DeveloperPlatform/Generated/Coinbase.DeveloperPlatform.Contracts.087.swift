public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm {
    public struct Eip7702: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm {
    public var eip7702: Coinbase.DeveloperPlatform.Path.Evm.Eip7702 { .init(contract: contract) }
}
