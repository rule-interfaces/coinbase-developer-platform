public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.Evm.Eip7702 {
    public struct DelegationOperations: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.Evm.Eip7702 {
    public var delegationOperations: Coinbase.DeveloperPlatform.Path.Evm.Eip7702.DelegationOperations { .init(contract: contract) }
}
