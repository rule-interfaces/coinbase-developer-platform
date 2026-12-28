public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolanaTokenBalance: Hashable, Sendable, JSON.Coded {
        public var amount: Coinbase.DeveloperPlatform.SolanaTokenAmount
        public var token: Coinbase.DeveloperPlatform.SolanaToken

        public init(amount: Coinbase.DeveloperPlatform.SolanaTokenAmount, token: Coinbase.DeveloperPlatform.SolanaToken) {
            self.amount = amount
            self.token = token
        }
    }
}
