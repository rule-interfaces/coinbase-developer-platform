import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmTypedDataFieldObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.EvmTypedDataFieldObservation.TypeValue
        @Named("typesMatched")
        public var typesMatched: Bool
        public var fields: [Coinbase.DeveloperPlatform.ObservedTypedDataField]

        public init(typesMatched: Bool, fields: [Coinbase.DeveloperPlatform.ObservedTypedDataField]) {
            self.typesMatched = typesMatched
            self.fields = fields
            self.type = .evmTypedDataField
        }

        private init(type: Coinbase.DeveloperPlatform.EvmTypedDataFieldObservation.TypeValue, typesMatched: Bool, fields: [Coinbase.DeveloperPlatform.ObservedTypedDataField]) {
            self.type = type
            self.typesMatched = typesMatched
            self.fields = fields
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmTypedDataFieldObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.EvmTypedDataFieldObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evmTypedDataField
    }
}
