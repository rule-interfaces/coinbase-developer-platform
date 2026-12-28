import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEndUserEvmTransactionSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SignEndUserEvmTransactionSimulationInput.Operation
        @Named("userId")
        public var userId: String
        public var address: String
        public var transaction: String

        public init(userId: String, address: String, transaction: String) {
            self.userId = userId
            self.address = address
            self.transaction = transaction
            self.operation = .signEndUserEvmTransaction
        }

        private init(operation: Coinbase.DeveloperPlatform.SignEndUserEvmTransactionSimulationInput.Operation, userId: String, address: String, transaction: String) {
            self.operation = operation
            self.userId = userId
            self.address = address
            self.transaction = transaction
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmTransactionSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmTransactionSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEndUserEvmTransaction
    }
}
