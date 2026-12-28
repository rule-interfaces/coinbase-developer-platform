import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPolicy: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("accountPolicyId")
        public var accountPolicyId: String

        public init(accountId: String, accountPolicyId: String) {
            self.accountId = accountId
            self.accountPolicyId = accountPolicyId
        }
    }
}
