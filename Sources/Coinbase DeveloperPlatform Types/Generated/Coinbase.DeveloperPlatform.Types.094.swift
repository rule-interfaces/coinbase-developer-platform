import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchedPolicyRule: Hashable, Sendable, JSON.Coded {
        public var policy: Coinbase.DeveloperPlatform.EvaluatedPolicy
        @Named("ruleIndex")
        public var ruleIndex: Int64
        public var rule: Coinbase.DeveloperPlatform.Rule
        public var observations: [Coinbase.DeveloperPlatform.PolicyCriterionObservation]?

        public init(
            policy: Coinbase.DeveloperPlatform.EvaluatedPolicy,
            ruleIndex: Int64,
            rule: Coinbase.DeveloperPlatform.Rule,
            observations: [Coinbase.DeveloperPlatform.PolicyCriterionObservation]? = nil
        ) {
            self.policy = policy
            self.ruleIndex = ruleIndex
            self.rule = rule
            self.observations = observations
        }
    }
}
