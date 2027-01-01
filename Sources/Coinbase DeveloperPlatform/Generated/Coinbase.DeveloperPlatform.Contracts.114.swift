public import Coinbase_DeveloperPlatform_Contracts_2

extension Coinbase.DeveloperPlatform.Path.PolicyEngine {
    public struct Policies: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path.PolicyEngine {
    public var policies: Coinbase.DeveloperPlatform.Path.PolicyEngine.Policies { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.PolicyEngine.Policies {
    public func list(
        groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ListQuery.GroupType? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        scope: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ListQuery.Scope? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Reply.List {
        try await self.contract.policyEngine.policies.list(
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ListQuery(groupType: groupType, pageSize: pageSize, pageToken: pageToken, scope: scope)
        )
    }

    public func create(
        scope: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Create.Scope,
        rules: [Coinbase.DeveloperPlatform.Rule],
        groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.CreateQuery.GroupType? = nil,
        description: String? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Policy {
        try await self.contract.policyEngine.policies.create(
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.CreateQuery(groupType: groupType),
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Create(scope: scope, rules: rules, description: description)
        )
    }
}
