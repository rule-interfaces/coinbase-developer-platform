public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEvmHashSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SignEvmHashSimulationInput.Operation
        public var address: String
        public var hash: String

        public init(address: String, hash: String) {
            self.address = address
            self.hash = hash
            self.operation = .signEvmHash
        }

        private init(operation: Coinbase.DeveloperPlatform.SignEvmHashSimulationInput.Operation, address: String, hash: String) {
            self.operation = operation
            self.address = address
            self.hash = hash
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEvmHashSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEvmHashSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEvmHash
    }
}
