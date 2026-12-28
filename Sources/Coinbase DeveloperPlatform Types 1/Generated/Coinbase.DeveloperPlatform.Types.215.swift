public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmMessageObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.EvmMessageObservation.TypeValue
        public var message: String
        public var encoding: Coinbase.DeveloperPlatform.EvmMessageObservation.Encoding
        public var truncated: Bool

        public init(message: String, encoding: Coinbase.DeveloperPlatform.EvmMessageObservation.Encoding, truncated: Bool) {
            self.message = message
            self.encoding = encoding
            self.truncated = truncated
            self.type = .evmMessage
        }

        private init(type: Coinbase.DeveloperPlatform.EvmMessageObservation.TypeValue, message: String, encoding: Coinbase.DeveloperPlatform.EvmMessageObservation.Encoding, truncated: Bool) {
            self.type = type
            self.message = message
            self.encoding = encoding
            self.truncated = truncated
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmMessageObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.EvmMessageObservation.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "utf8": .utf8
            case "hex": .hex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .utf8: "utf8"
        case .hex: "hex"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmMessageObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evmMessage
    }
}

extension Coinbase.DeveloperPlatform.EvmMessageObservation {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case utf8
        case hex
        case other(String)
    }
}
