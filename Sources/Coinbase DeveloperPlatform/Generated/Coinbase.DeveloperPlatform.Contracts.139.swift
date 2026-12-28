public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Data {
    public struct Evm: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Data {
    public var evm: Coinbase.DeveloperPlatform.Path.Data.Evm { .init(contract: contract) }
}
