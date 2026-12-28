public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolNetworkObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SolNetworkObservation.TypeValue
        public var network: String?

        public init(network: String? = nil) {
            self.network = network
            self.type = .solNetwork
        }

        private init(type: Coinbase.DeveloperPlatform.SolNetworkObservation.TypeValue, network: String?) {
            self.type = type
            self.network = network
        }
    }
}

extension Coinbase.DeveloperPlatform.SolNetworkObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SolNetworkObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case solNetwork
    }
}
