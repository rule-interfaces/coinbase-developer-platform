public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenFee: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var token: String

        public init(amount: String, token: String) {
            self.amount = amount
            self.token = token
        }
    }
}
