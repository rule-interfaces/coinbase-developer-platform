public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignSolMessageSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SignSolMessageSimulationInput.Operation
        public var address: String
        public var message: String
        public var encoding: Coinbase.DeveloperPlatform.SignSolMessageSimulationInput.Encoding?

        public init(address: String, message: String, encoding: Coinbase.DeveloperPlatform.SignSolMessageSimulationInput.Encoding? = nil) {
            self.address = address
            self.message = message
            self.encoding = encoding
            self.operation = .signSolMessage
        }

        private init(
            operation: Coinbase.DeveloperPlatform.SignSolMessageSimulationInput.Operation,
            address: String,
            message: String,
            encoding: Coinbase.DeveloperPlatform.SignSolMessageSimulationInput.Encoding?
        ) {
            self.operation = operation
            self.address = address
            self.message = message
            self.encoding = encoding
        }
    }
}

extension Coinbase.DeveloperPlatform.SignSolMessageSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignSolMessageSimulationInput.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "utf8": .utf8
            case "base64": .base64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .utf8: "utf8"
        case .base64: "base64"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.SignSolMessageSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSolMessage
    }
}

extension Coinbase.DeveloperPlatform.SignSolMessageSimulationInput {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case utf8
        case base64
        case other(String)
    }
}
