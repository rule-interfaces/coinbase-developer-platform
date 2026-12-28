public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatedUnit: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var count: Int64
        public var address: String?

        public init(index: Int64, count: Int64, address: String? = nil) {
            self.index = index
            self.count = count
            self.address = address
        }
    }
}
