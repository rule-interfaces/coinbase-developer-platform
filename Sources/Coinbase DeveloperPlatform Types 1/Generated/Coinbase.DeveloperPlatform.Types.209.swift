public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmTypedStringCondition: Hashable, Sendable, JSON.Coded {
        public var match: String
        public var path: String

        public init(match: String, path: String) {
            self.match = match
            self.path = path
        }
    }
}
