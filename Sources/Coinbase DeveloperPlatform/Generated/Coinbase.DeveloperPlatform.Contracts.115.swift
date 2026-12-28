public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.PolicyEngine {
    public struct Simulate: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.PolicyEngine {
    public var simulate: Coinbase.DeveloperPlatform.Path.PolicyEngine.Simulate { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.PolicyEngine.Simulate {
    public func create(
        _ query: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Simulate.Request.CreateQuery,
        _ request: Coinbase.DeveloperPlatform.SimulatePoliciesRequest
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.PolicySimulationResult {
        try await self.contract.policyEngine.simulate.create(query, request)
    }
}
