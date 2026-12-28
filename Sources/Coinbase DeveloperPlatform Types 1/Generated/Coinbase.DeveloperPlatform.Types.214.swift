public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmDataObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.EvmDataObservation.TypeValue
        public var arguments: [Coinbase.DeveloperPlatform.ObservedArgument]
        public var selector: String?
        public var function: String?

        public init(arguments: [Coinbase.DeveloperPlatform.ObservedArgument], selector: String? = nil, function: String? = nil) {
            self.arguments = arguments
            self.selector = selector
            self.function = function
            self.type = .evmData
        }

        private init(type: Coinbase.DeveloperPlatform.EvmDataObservation.TypeValue, arguments: [Coinbase.DeveloperPlatform.ObservedArgument], selector: String?, function: String?) {
            self.type = type
            self.arguments = arguments
            self.selector = selector
            self.function = function
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmDataObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.EvmDataObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evmData
    }
}
