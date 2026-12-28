import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplValueCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SplValueCriterion.TypeValue
        @Named("splValue")
        public var splValue: String
        public var `operator`: String

        public init(splValue: String, operator: String) {
            self.splValue = splValue
            self.`operator` = `operator`
            self.type = .splValue
        }

        private init(type: Coinbase.DeveloperPlatform.SplValueCriterion.TypeValue, splValue: String, operator: String) {
            self.type = type
            self.splValue = splValue
            self.`operator` = `operator`
        }
    }
}

extension Coinbase.DeveloperPlatform.SplValueCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SplValueCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splValue
    }
}
