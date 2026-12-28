import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEndUserEvmTypedDataSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SignEndUserEvmTypedDataSimulationInput.Operation
        @Named("userId")
        public var userId: String
        public var address: String
        @Named("typedData")
        public var typedData: Coinbase.DeveloperPlatform.EIP712Message

        public init(userId: String, address: String, typedData: Coinbase.DeveloperPlatform.EIP712Message) {
            self.userId = userId
            self.address = address
            self.typedData = typedData
            self.operation = .signEndUserEvmTypedData
        }

        private init(operation: Coinbase.DeveloperPlatform.SignEndUserEvmTypedDataSimulationInput.Operation, userId: String, address: String, typedData: Coinbase.DeveloperPlatform.EIP712Message) {
            self.operation = operation
            self.userId = userId
            self.address = address
            self.typedData = typedData
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmTypedDataSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEndUserEvmTypedDataSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEndUserEvmTypedData
    }
}
