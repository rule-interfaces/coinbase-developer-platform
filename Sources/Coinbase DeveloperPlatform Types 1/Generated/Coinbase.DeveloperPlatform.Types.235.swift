public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservedArgument: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var value: String
        public var truncated: Bool

        public init(name: String, type: String, value: String, truncated: Bool) {
            self.name = name
            self.type = type
            self.value = value
            self.truncated = truncated
        }
    }
}
