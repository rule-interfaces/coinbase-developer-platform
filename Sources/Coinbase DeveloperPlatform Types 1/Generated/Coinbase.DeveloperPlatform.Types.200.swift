import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DepositDestinationTargetAccount: Hashable, Sendable, JSON.Coded {
        public var asset: String
        @Named("accountId")
        public var accountId: String?

        public init(asset: String, accountId: String? = nil) {
            self.asset = asset
            self.accountId = accountId
        }
    }
}
