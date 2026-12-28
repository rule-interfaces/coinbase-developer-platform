import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EthValueObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.EthValueObservation.TypeValue
        @Named("ethValue")
        public var ethValue: String

        public init(ethValue: String) {
            self.ethValue = ethValue
            self.type = .ethValue
        }

        private init(type: Coinbase.DeveloperPlatform.EthValueObservation.TypeValue, ethValue: String) {
            self.type = type
            self.ethValue = ethValue
        }
    }
}

extension Coinbase.DeveloperPlatform.EthValueObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.EthValueObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ethValue
    }
}
