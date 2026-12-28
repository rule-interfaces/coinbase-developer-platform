public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmTypedNumericalCondition: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var `operator`: String
        public var path: String

        public init(value: String, operator: String, path: String) {
            self.value = value
            self.`operator` = `operator`
            self.path = path
        }
    }
}
