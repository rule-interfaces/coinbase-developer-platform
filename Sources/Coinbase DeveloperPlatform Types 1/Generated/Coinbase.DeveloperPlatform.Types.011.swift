import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransfersAccount: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var asset: String

        public init(accountId: String, asset: String) {
            self.accountId = accountId
            self.asset = asset
        }
    }
}
