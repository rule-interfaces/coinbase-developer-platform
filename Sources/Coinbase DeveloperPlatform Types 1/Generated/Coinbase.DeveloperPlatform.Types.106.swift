public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SiweAuthentication: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SiweAuthentication.TypeValue
        public var address: String

        public init(address: String) {
            self.address = address
            self.type = .siwe
        }

        private init(type: Coinbase.DeveloperPlatform.SiweAuthentication.TypeValue, address: String) {
            self.type = type
            self.address = address
        }
    }
}

extension Coinbase.DeveloperPlatform.SiweAuthentication.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SiweAuthentication {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case siwe
    }
}
