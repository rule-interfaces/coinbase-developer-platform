import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetUSDChangeCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.NetUSDChangeCriterion.TypeValue
        @Named("changeCents")
        public var changeCents: Int64
        public var `operator`: String

        public init(changeCents: Int64, operator: String) {
            self.changeCents = changeCents
            self.`operator` = `operator`
            self.type = .netUsdChange
        }

        private init(type: Coinbase.DeveloperPlatform.NetUSDChangeCriterion.TypeValue, changeCents: Int64, operator: String) {
            self.type = type
            self.changeCents = changeCents
            self.`operator` = `operator`
        }
    }
}

extension Coinbase.DeveloperPlatform.NetUSDChangeCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.NetUSDChangeCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case netUsdChange = "netUSDChange"
    }
}
