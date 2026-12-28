import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplValueObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SplValueObservation.TypeValue
        @Named("splValues")
        public var splValues: [String]

        public init(splValues: [String]) {
            self.splValues = splValues
            self.type = .splValue
        }

        private init(type: Coinbase.DeveloperPlatform.SplValueObservation.TypeValue, splValues: [String]) {
            self.type = type
            self.splValues = splValues
        }
    }
}

extension Coinbase.DeveloperPlatform.SplValueObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SplValueObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splValue
    }
}
