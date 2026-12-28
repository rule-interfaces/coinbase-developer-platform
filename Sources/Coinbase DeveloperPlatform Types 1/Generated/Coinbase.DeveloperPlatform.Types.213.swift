import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmNetworkObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.EvmNetworkObservation.TypeValue
        public var network: String?
        @Named("chainId")
        public var chainId: Int64?

        public init(network: String? = nil, chainId: Int64? = nil) {
            self.network = network
            self.chainId = chainId
            self.type = .evmNetwork
        }

        private init(type: Coinbase.DeveloperPlatform.EvmNetworkObservation.TypeValue, network: String?, chainId: Int64?) {
            self.type = type
            self.network = network
            self.chainId = chainId
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmNetworkObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.EvmNetworkObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evmNetwork
    }
}
