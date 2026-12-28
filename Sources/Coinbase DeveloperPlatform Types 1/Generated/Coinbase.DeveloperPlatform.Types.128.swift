import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEndUserEvmHashSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SignEndUserEvmHashSimulationInput.Operation
        @Named("userId")
        public var userId: String
        public var address: String
        public var hash: String

        public init(userId: String, address: String, hash: String) {
            self.userId = userId
            self.address = address
            self.hash = hash
            self.operation = .signEndUserEvmHash
        }

        private init(operation: Coinbase.DeveloperPlatform.SignEndUserEvmHashSimulationInput.Operation, userId: String, address: String, hash: String) {
            self.operation = operation
            self.userId = userId
            self.address = address
            self.hash = hash
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmHashSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmHashSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEndUserEvmHash
    }
}
