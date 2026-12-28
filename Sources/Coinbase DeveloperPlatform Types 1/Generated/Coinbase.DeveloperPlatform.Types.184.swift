public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmMessageCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.EvmMessageCriterion.TypeValue
        public var match: String

        public init(match: String) {
            self.match = match
            self.type = .evmMessage
        }

        private init(type: Coinbase.DeveloperPlatform.EvmMessageCriterion.TypeValue, match: String) {
            self.type = type
            self.match = match
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmMessageCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.EvmMessageCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evmMessage
    }
}
