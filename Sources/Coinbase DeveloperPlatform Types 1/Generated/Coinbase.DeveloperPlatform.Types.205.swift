import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbiInput: Hashable, Sendable, JSON.Coded {
        public var type: Coinbase.DeveloperPlatform.AbiInput.TypeValue
        @Named("additionalProperties")
        public var additionalProperties: JSON?

        public init(type: Coinbase.DeveloperPlatform.AbiInput.TypeValue, additionalProperties: JSON? = nil) {
            self.type = type
            self.additionalProperties = additionalProperties
        }
    }
}

extension Coinbase.DeveloperPlatform.AbiInput.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "constructor": .constructor
            case "error": .error
            case "event": .event
            case "fallback": .fallback
            case "receive": .receive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .constructor: "constructor"
        case .error: "error"
        case .event: "event"
        case .fallback: "fallback"
        case .receive: "receive"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.AbiInput {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case constructor
        case error
        case event
        case fallback
        case receive
        case other(String)
    }
}
