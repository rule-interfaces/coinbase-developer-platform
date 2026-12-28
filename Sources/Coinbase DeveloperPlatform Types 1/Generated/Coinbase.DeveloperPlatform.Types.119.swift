public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEvmTransactionSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SignEvmTransactionSimulationInput.Operation
        public var address: String
        public var transaction: String

        public init(address: String, transaction: String) {
            self.address = address
            self.transaction = transaction
            self.operation = .signEvmTransaction
        }

        private init(operation: Coinbase.DeveloperPlatform.SignEvmTransactionSimulationInput.Operation, address: String, transaction: String) {
            self.operation = operation
            self.address = address
            self.transaction = transaction
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEvmTransactionSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEvmTransactionSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEvmTransaction
    }
}
