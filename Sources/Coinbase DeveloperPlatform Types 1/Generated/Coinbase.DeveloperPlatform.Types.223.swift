public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MintAddressObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.MintAddressObservation.TypeValue
        public var addresses: [String]

        public init(addresses: [String]) {
            self.addresses = addresses
            self.type = .mintAddress
        }

        private init(type: Coinbase.DeveloperPlatform.MintAddressObservation.TypeValue, addresses: [String]) {
            self.type = type
            self.addresses = addresses
        }
    }
}

extension Coinbase.DeveloperPlatform.MintAddressObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.MintAddressObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mintAddress
    }
}
