import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppliedAccountPolicy: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("accountPolicyId")
        public var accountPolicyId: String?

        public init(accountId: String, accountPolicyId: String? = nil) {
            self.accountId = accountId
            self.accountPolicyId = accountPolicyId
        }
    }
}
