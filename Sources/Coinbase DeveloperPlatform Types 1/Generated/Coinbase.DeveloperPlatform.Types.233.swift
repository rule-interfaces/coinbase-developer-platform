public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolDataParameterCondition: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var `operator`: String
        public var value: String

        public init(name: String, operator: String, value: String) {
            self.name = name
            self.`operator` = `operator`
            self.value = value
        }
    }
}
