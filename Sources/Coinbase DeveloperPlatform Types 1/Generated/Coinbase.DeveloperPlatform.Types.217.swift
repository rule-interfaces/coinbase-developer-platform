public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmTypedDataVerifyingContractObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.EvmTypedDataVerifyingContractObservation.TypeValue
        public var address: String?

        public init(address: String? = nil) {
            self.address = address
            self.type = .evmTypedDataVerifyingContract
        }

        private init(type: Coinbase.DeveloperPlatform.EvmTypedDataVerifyingContractObservation.TypeValue, address: String?) {
            self.type = type
            self.address = address
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmTypedDataVerifyingContractObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.EvmTypedDataVerifyingContractObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evmTypedDataVerifyingContract
    }
}
