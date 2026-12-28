public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenBalance: Hashable, Sendable, JSON.Coded {
        public var amount: Coinbase.DeveloperPlatform.TokenAmount
        public var token: Coinbase.DeveloperPlatform.Token

        public init(amount: Coinbase.DeveloperPlatform.TokenAmount, token: Coinbase.DeveloperPlatform.Token) {
            self.amount = amount
            self.token = token
        }
    }
}
