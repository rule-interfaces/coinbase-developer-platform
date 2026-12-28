public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402BatchSettlementSettlePayload: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.X402BatchSettlementSettlePayload.TypeValue
        public var receiver: String
        public var token: String

        public init(receiver: String, token: String) {
            self.receiver = receiver
            self.token = token
            self.type = .settle
        }

        private init(type: Coinbase.DeveloperPlatform.X402BatchSettlementSettlePayload.TypeValue, receiver: String, token: String) {
            self.type = type
            self.receiver = receiver
            self.token = token
        }
    }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementSettlePayload.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementSettlePayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case settle
    }
}
