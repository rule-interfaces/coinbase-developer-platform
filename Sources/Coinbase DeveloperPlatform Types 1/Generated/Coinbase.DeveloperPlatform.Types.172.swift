import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BorrowPositionDebt: Hashable, Sendable, JSON.Coded {
        @Named("assetId")
        public var assetId: String
        public var token: Coinbase.DeveloperPlatform.BorrowProductToken
        public var amount: String
        @Named("borrowApyBps")
        public var borrowApyBps: Int64?

        public init(assetId: String, token: Coinbase.DeveloperPlatform.BorrowProductToken, amount: String, borrowApyBps: Int64? = nil) {
            self.assetId = assetId
            self.token = token
            self.amount = amount
            self.borrowApyBps = borrowApyBps
        }
    }
}
