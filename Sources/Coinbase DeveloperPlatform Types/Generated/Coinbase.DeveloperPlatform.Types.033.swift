import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicySimulationResult: Hashable, Sendable, JSON.Coded {
        public var action: Coinbase.DeveloperPlatform.PolicySimulationResult.Action
        public var reason: Coinbase.DeveloperPlatform.PolicySimulationResult.Reason
        @Named("unmatchedRules")
        public var unmatchedRules: [Coinbase.DeveloperPlatform.UnmatchedPolicyRule]
        @Named("evaluatedPolicies")
        public var evaluatedPolicies: [Coinbase.DeveloperPlatform.EvaluatedPolicy]
        @Named("matchedRule")
        public var matchedRule: Coinbase.DeveloperPlatform.MatchedPolicyRule?
        @Named("evaluatedUnit")
        public var evaluatedUnit: Coinbase.DeveloperPlatform.EvaluatedUnit?

        public init(
            action: Coinbase.DeveloperPlatform.PolicySimulationResult.Action,
            reason: Coinbase.DeveloperPlatform.PolicySimulationResult.Reason,
            unmatchedRules: [Coinbase.DeveloperPlatform.UnmatchedPolicyRule],
            evaluatedPolicies: [Coinbase.DeveloperPlatform.EvaluatedPolicy],
            matchedRule: Coinbase.DeveloperPlatform.MatchedPolicyRule? = nil,
            evaluatedUnit: Coinbase.DeveloperPlatform.EvaluatedUnit? = nil
        ) {
            self.action = action
            self.reason = reason
            self.unmatchedRules = unmatchedRules
            self.evaluatedPolicies = evaluatedPolicies
            self.matchedRule = matchedRule
            self.evaluatedUnit = evaluatedUnit
        }
    }
}

extension Coinbase.DeveloperPlatform.PolicySimulationResult.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accept": .accept
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accept: "accept"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.PolicySimulationResult.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rule_accepted": .ruleAccepted
            case "rule_rejected": .ruleRejected
            case "no_rule_matched": .noRuleMatched
            case "no_rule_for_operation": .noRuleForOperation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ruleAccepted: "rule_accepted"
        case .ruleRejected: "rule_rejected"
        case .noRuleMatched: "no_rule_matched"
        case .noRuleForOperation: "no_rule_for_operation"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.PolicySimulationResult {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accept
        case reject
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.PolicySimulationResult {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ruleAccepted
        case ruleRejected
        case noRuleMatched
        case noRuleForOperation
        case other(String)
    }
}
