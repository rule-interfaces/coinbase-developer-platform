import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendUserOperationSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SendUserOperationSimulationInput.Operation
        public var address: String
        @Named("userOpHash")
        public var userOpHash: String

        public init(address: String, userOpHash: String) {
            self.address = address
            self.userOpHash = userOpHash
            self.operation = .sendUserOperation
        }

        private init(operation: Coinbase.DeveloperPlatform.SendUserOperationSimulationInput.Operation, address: String, userOpHash: String) {
            self.operation = operation
            self.address = address
            self.userOpHash = userOpHash
        }
    }
}

extension Coinbase.DeveloperPlatform.SendUserOperationSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SendUserOperationSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendUserOperation
    }
}
