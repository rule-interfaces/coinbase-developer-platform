public import Coder
public import Coinbase_DeveloperPlatform_Contracts_2
public import IETF_RFC_3339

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
        rules: [Coinbase.DeveloperPlatform.Rule],
        groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceQuery.GroupType? = nil,
        description: String? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Policy {
        try await self.contract.policyEngine.policies.replace(
            policyId: self.policyId,
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceQuery(groupType: groupType),
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Replace(rules: rules, description: description)
        )
    }

    public func delete(
        groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteQuery.GroupType? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) {
        try await self.contract.policyEngine.policies.delete(
            policyId: self.policyId,
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteQuery(groupType: groupType),
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteHeaders(xIdempotencyKey: xIdempotencyKey)
        )
    }

    public func pause(
        groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseQuery.GroupType? = nil,
        resumeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Policy {
        try await self.contract.policyEngine.policies.pause(
            policyId: self.policyId,
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseQuery(groupType: groupType),
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Pause(resumeAt: resumeAt)
        )
    }

    public func resume(
        groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeQuery.GroupType? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Policy {
        try await self.contract.policyEngine.policies.resume(
            policyId: self.policyId,
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeQuery(groupType: groupType),
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeHeaders(xIdempotencyKey: xIdempotencyKey)
        )
    }
}
