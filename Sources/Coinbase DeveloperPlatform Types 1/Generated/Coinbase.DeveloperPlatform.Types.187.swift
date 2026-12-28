import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolValueCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SolValueCriterion.TypeValue
        @Named("solValue")
        public var solValue: String
        public var `operator`: String

        public init(solValue: String, operator: String) {
            self.solValue = solValue
            self.`operator` = `operator`
            self.type = .solValue
        }

        private init(type: Coinbase.DeveloperPlatform.SolValueCriterion.TypeValue, solValue: String, operator: String) {
            self.type = type
            self.solValue = solValue
            self.`operator` = `operator`
        }
    }
}

extension Coinbase.DeveloperPlatform.SolValueCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SolValueCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case solValue
    }
}
