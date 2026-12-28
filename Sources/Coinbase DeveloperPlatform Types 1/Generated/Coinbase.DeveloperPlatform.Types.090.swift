import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundCoinbase: Hashable, Sendable, JSON.Coded {
        @Named("coinbaseUserId")
        public var coinbaseUserId: String
        public var asset: String

        public init(coinbaseUserId: String, asset: String) {
            self.coinbaseUserId = coinbaseUserId
            self.asset = asset
        }
    }
}
