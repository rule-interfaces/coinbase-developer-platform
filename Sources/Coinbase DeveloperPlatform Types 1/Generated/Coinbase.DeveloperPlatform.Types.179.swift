import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommonSwapResponseIssuesBalance: Hashable, Sendable, JSON.Coded {
        public var token: String
        @Named("currentBalance")
        public var currentBalance: String
        @Named("requiredBalance")
        public var requiredBalance: String

        public init(token: String, currentBalance: String, requiredBalance: String) {
            self.token = token
            self.currentBalance = currentBalance
            self.requiredBalance = requiredBalance
        }
    }
}
