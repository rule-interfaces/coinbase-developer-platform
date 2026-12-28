public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEvmMessageSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SignEvmMessageSimulationInput.Operation
        public var address: String
        public var message: String

        public init(address: String, message: String) {
            self.address = address
            self.message = message
            self.operation = .signEvmMessage
        }

        private init(operation: Coinbase.DeveloperPlatform.SignEvmMessageSimulationInput.Operation, address: String, message: String) {
            self.operation = operation
            self.address = address
            self.message = message
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEvmMessageSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEvmMessageSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEvmMessage
    }
}
