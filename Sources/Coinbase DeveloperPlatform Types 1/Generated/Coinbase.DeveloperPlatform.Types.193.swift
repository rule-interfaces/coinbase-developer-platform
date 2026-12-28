public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolMessageCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.SolMessageCriterion.TypeValue
        public var match: String

        public init(match: String) {
            self.match = match
            self.type = .solMessage
        }

        private init(type: Coinbase.DeveloperPlatform.SolMessageCriterion.TypeValue, match: String) {
            self.type = type
            self.match = match
        }
    }
}

extension Coinbase.DeveloperPlatform.SolMessageCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SolMessageCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case solMessage
    }
}
