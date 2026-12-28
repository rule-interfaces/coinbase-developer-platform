import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolValueObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SolValueObservation.TypeValue
        @Named("solValues")
        public var solValues: [String]

        public init(solValues: [String]) {
            self.solValues = solValues
            self.type = .solValue
        }

        private init(type: Coinbase.DeveloperPlatform.SolValueObservation.TypeValue, solValues: [String]) {
            self.type = type
            self.solValues = solValues
        }
    }
}

extension Coinbase.DeveloperPlatform.SolValueObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SolValueObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case solValue
    }
}
