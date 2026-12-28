public import Coinbase_DeveloperPlatform_Contracts_2
public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform.Path.PolicyEngine {
    public struct Policy: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
        package let policyId: String
    }
}

extension Coinbase.DeveloperPlatform.Path.PolicyEngine {
    public func policy(_ policyId: String) -> Coinbase.DeveloperPlatform.Path.PolicyEngine.Policy { .init(contract: contract, policyId: policyId) }
}

extension Coinbase.DeveloperPlatform.Path.PolicyEngine.Policy {
    public func get(
        groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.GetQuery.GroupType? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Policy {
        try await self.contract.policyEngine.policies.get(policyId: self.policyId, CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.GetQuery(groupType: groupType))
    }

    public func replace(
        _ query: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceQuery,
        _ headers: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Replace
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Policy {
        try await self.contract.policyEngine.policies.replace(policyId: self.policyId, query, headers, request)
    }

    public func delete(
        _ query: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteQuery,
        _ headers: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteHeaders
    ) async throws(Coinbase.DeveloperPlatform.Failure) {
        try await self.contract.policyEngine.policies.delete(policyId: self.policyId, query, headers)
    }

    public func pause(
        _ query: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseQuery,
        _ headers: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseHeaders,
        _ request: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Pause
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Policy {
        try await self.contract.policyEngine.policies.pause(policyId: self.policyId, query, headers, request)
    }

    public func resume(
        _ query: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeQuery,
        _ headers: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeHeaders
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Policy {
        try await self.contract.policyEngine.policies.resume(policyId: self.policyId, query, headers)
    }
}
