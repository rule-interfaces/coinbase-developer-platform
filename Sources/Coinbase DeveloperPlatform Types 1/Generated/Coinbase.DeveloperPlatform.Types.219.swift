public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolAddressObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SolAddressObservation.TypeValue
        public var addresses: [String]

        public init(addresses: [String]) {
            self.addresses = addresses
            self.type = .solAddress
        }

        private init(type: Coinbase.DeveloperPlatform.SolAddressObservation.TypeValue, addresses: [String]) {
            self.type = type
            self.addresses = addresses
        }
    }
}

extension Coinbase.DeveloperPlatform.SolAddressObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SolAddressObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case solAddress
    }
}
