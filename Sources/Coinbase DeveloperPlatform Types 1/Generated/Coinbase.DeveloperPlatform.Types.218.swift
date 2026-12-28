import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetUSDChangeObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.NetUSDChangeObservation.TypeValue
        public var skipped: Bool
        @Named("changeCents")
        public var changeCents: Int64?

        public init(skipped: Bool, changeCents: Int64? = nil) {
            self.skipped = skipped
            self.changeCents = changeCents
            self.type = .netUsdChange
        }

        private init(type: Coinbase.DeveloperPlatform.NetUSDChangeObservation.TypeValue, skipped: Bool, changeCents: Int64?) {
            self.type = type
            self.skipped = skipped
            self.changeCents = changeCents
        }
    }
}

extension Coinbase.DeveloperPlatform.NetUSDChangeObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.NetUSDChangeObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case netUsdChange = "netUSDChange"
    }
}
