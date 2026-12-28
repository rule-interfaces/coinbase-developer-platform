public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountDetail: Hashable, Sendable, JSON.Coded {
        public var available: String
        public var total: String

        public init(available: String, total: String) {
            self.available = available
            self.total = total
        }
    }
}
