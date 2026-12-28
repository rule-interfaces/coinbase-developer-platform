import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEvmTypedDataSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SignEvmTypedDataSimulationInput.Operation
        public var address: String
        public var domain: Coinbase.DeveloperPlatform.EIP712Domain
        public var types: JSON
        @Named("primaryType")
        public var primaryType: String
        public var message: JSON

        public init(address: String, domain: Coinbase.DeveloperPlatform.EIP712Domain, types: JSON, primaryType: String, message: JSON) {
            self.address = address
            self.domain = domain
            self.types = types
            self.primaryType = primaryType
            self.message = message
            self.operation = .signEvmTypedData
        }

        private init(
            operation: Coinbase.DeveloperPlatform.SignEvmTypedDataSimulationInput.Operation,
            address: String,
            domain: Coinbase.DeveloperPlatform.EIP712Domain,
            types: JSON,
            primaryType: String,
            message: JSON
        ) {
            self.operation = operation
            self.address = address
            self.domain = domain
            self.types = types
            self.primaryType = primaryType
            self.message = message
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEvmTypedDataSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEvmTypedDataSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEvmTypedData
    }
}
