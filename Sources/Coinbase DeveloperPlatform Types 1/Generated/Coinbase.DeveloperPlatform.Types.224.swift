public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolMessageObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SolMessageObservation.TypeValue
        public var message: String
        public var encoding: Coinbase.DeveloperPlatform.SolMessageObservation.Encoding
        public var truncated: Bool

        public init(message: String, encoding: Coinbase.DeveloperPlatform.SolMessageObservation.Encoding, truncated: Bool) {
            self.message = message
            self.encoding = encoding
            self.truncated = truncated
            self.type = .solMessage
        }

        private init(type: Coinbase.DeveloperPlatform.SolMessageObservation.TypeValue, message: String, encoding: Coinbase.DeveloperPlatform.SolMessageObservation.Encoding, truncated: Bool) {
            self.type = type
            self.message = message
            self.encoding = encoding
            self.truncated = truncated
        }
    }
}

extension Coinbase.DeveloperPlatform.SolMessageObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SolMessageObservation.Encoding {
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

extension Coinbase.DeveloperPlatform.SolMessageObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case solMessage
    }
}

extension Coinbase.DeveloperPlatform.SolMessageObservation {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case utf8
        case hex
        case other(String)
    }
}
