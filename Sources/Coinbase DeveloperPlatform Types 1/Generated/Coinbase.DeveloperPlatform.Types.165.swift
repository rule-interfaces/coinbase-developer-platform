import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSourceCoinbase: Hashable, Sendable, JSON.Coded {
        @Named("coinbaseUserId")
        public var coinbaseUserId: String

        public init(coinbaseUserId: String) {
            self.coinbaseUserId = coinbaseUserId
        }
    }
}
