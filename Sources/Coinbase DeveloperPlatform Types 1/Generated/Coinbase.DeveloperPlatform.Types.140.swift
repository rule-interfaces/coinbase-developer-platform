public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolanaTokenAmount: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var decimals: Int64

        public init(amount: String, decimals: Int64) {
            self.amount = amount
            self.decimals = decimals
        }
    }
}
