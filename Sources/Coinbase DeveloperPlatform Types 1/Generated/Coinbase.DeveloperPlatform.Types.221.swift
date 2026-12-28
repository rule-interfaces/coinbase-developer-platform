public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplAddressObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SplAddressObservation.TypeValue
        public var addresses: [String]

        public init(addresses: [String]) {
            self.addresses = addresses
            self.type = .splAddress
        }

        private init(type: Coinbase.DeveloperPlatform.SplAddressObservation.TypeValue, addresses: [String]) {
            self.type = type
            self.addresses = addresses
        }
    }
}

extension Coinbase.DeveloperPlatform.SplAddressObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SplAddressObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splAddress
    }
}
