import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path {
    public struct DepositDestination: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let depositDestinationId: String
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public func depositDestination(_ depositDestinationId: String) -> Coinbase.DeveloperPlatform.Path.DepositDestination { .init(contract: contract, depositDestinationId: depositDestinationId) }
}

extension Coinbase.DeveloperPlatform.Path.DepositDestination {
    public func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.DepositDestination {
        try await self.contract.depositDestinations.get(depositDestinationId: self.depositDestinationId)
    }
}
