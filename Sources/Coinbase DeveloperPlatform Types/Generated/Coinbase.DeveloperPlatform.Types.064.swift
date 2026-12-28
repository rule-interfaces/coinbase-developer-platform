import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MorphoBlueProtocolDetails: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.MorphoBlueProtocolDetails.TypeValue
        @Named("marketParams")
        public var marketParams: Coinbase.DeveloperPlatform.MorphoBlueMarketParams

        public init(marketParams: Coinbase.DeveloperPlatform.MorphoBlueMarketParams) {
            self.marketParams = marketParams
            self.type = .morphoBlue
        }

        private init(type: Coinbase.DeveloperPlatform.MorphoBlueProtocolDetails.TypeValue, marketParams: Coinbase.DeveloperPlatform.MorphoBlueMarketParams) {
            self.type = type
            self.marketParams = marketParams
        }
    }
}

extension Coinbase.DeveloperPlatform.MorphoBlueProtocolDetails.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.MorphoBlueProtocolDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case morphoBlue = "morpho_blue"
    }
}
