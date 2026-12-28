import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EthValueCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.EthValueCriterion.TypeValue
        @Named("ethValue")
        public var ethValue: String
        public var `operator`: String

        public init(ethValue: String, operator: String) {
            self.ethValue = ethValue
            self.`operator` = `operator`
            self.type = .ethValue
        }

        private init(type: Coinbase.DeveloperPlatform.EthValueCriterion.TypeValue, ethValue: String, operator: String) {
            self.type = type
            self.ethValue = ethValue
            self.`operator` = `operator`
        }
    }
}

extension Coinbase.DeveloperPlatform.EthValueCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.EthValueCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ethValue
    }
}
