public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BorrowProductToken: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var symbol: String
        public var decimals: Int64

        public init(address: String, symbol: String, decimals: Int64) {
            self.address = address
            self.symbol = symbol
            self.decimals = decimals
        }
    }
}
