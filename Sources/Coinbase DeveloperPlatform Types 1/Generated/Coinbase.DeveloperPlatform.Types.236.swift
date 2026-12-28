import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservedTypedDataField: Hashable, Sendable, JSON.Coded {
        @Named("conditionIndex")
        public var conditionIndex: Int64
        public var truncated: Bool
        public var value: String?

        public init(conditionIndex: Int64, truncated: Bool, value: String? = nil) {
            self.conditionIndex = conditionIndex
            self.truncated = truncated
            self.value = value
        }
    }
}
