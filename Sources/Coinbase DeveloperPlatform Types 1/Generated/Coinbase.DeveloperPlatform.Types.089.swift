public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundWallet: Hashable, Sendable, JSON.Coded {
        public var address: String

        public init(address: String) {
            self.address = address
        }
    }
}
