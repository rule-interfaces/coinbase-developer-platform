public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateOfBirthLenient: Hashable, Sendable, JSON.Coded {
        public var day: String?
        public var month: String?
        public var year: String?

        public init(day: String? = nil, month: String? = nil, year: String? = nil) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}
