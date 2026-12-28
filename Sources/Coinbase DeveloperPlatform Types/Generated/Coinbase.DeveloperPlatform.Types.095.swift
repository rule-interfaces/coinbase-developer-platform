import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmatchedPolicyRule: Hashable, Sendable, JSON.Coded {
        public var policy: Coinbase.DeveloperPlatform.EvaluatedPolicy
        @Named("ruleIndex")
        public var ruleIndex: Int64
        @Named("criterionIndex")
        public var criterionIndex: Int64
        public var criterion: Coinbase.DeveloperPlatform.PolicyCriterion
        public var observed: Coinbase.DeveloperPlatform.PolicyCriterionObservation?

        public init(
            policy: Coinbase.DeveloperPlatform.EvaluatedPolicy,
            ruleIndex: Int64,
            criterionIndex: Int64,
            criterion: Coinbase.DeveloperPlatform.PolicyCriterion,
            observed: Coinbase.DeveloperPlatform.PolicyCriterionObservation? = nil
        ) {
            self.policy = policy
            self.ruleIndex = ruleIndex
            self.criterionIndex = criterionIndex
            self.criterion = criterion
            self.observed = observed
        }
    }
}
