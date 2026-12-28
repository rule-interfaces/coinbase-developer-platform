public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSessionBalances: Hashable, Sendable, JSON.Coded {
        public var capturable: String?
        public var captured: String?
        public var refundable: String?
        public var refunded: String?

        public init(capturable: String? = nil, captured: String? = nil, refundable: String? = nil, refunded: String? = nil) {
            self.capturable = capturable
            self.captured = captured
            self.refundable = refundable
            self.refunded = refunded
        }
    }
}
