public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmAddressObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.EvmAddressObservation.TypeValue
        public var address: String?

        public init(address: String? = nil) {
            self.address = address
            self.type = .evmAddress
        }

        private init(type: Coinbase.DeveloperPlatform.EvmAddressObservation.TypeValue, address: String?) {
            self.type = type
            self.address = address
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmAddressObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.EvmAddressObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evmAddress
    }
}
