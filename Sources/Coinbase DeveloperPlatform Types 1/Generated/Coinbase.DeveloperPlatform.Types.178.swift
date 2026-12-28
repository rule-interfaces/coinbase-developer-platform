import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommonSwapResponseIssuesAllowance: Hashable, Sendable, JSON.Coded {
        @Named("currentAllowance")
        public var currentAllowance: String
        public var spender: String

        public init(currentAllowance: String, spender: String) {
            self.currentAllowance = currentAllowance
            self.spender = spender
        }
    }
}
