import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEndUserEvmMessageSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SignEndUserEvmMessageSimulationInput.Operation
        @Named("userId")
        public var userId: String
        public var address: String
        public var message: String

        public init(userId: String, address: String, message: String) {
            self.userId = userId
            self.address = address
            self.message = message
            self.operation = .signEndUserEvmMessage
        }

        private init(operation: Coinbase.DeveloperPlatform.SignEndUserEvmMessageSimulationInput.Operation, userId: String, address: String, message: String) {
            self.operation = operation
            self.userId = userId
            self.address = address
            self.message = message
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmMessageSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmMessageSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEndUserEvmMessage
    }
}
