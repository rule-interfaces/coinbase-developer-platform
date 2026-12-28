import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolanaSubscriptionPayload: Hashable, Sendable, JSON.Coded {
        @Named("payloadId")
        public var payloadId: String
        public let type: Coinbase.DeveloperPlatform.SolanaSubscriptionPayload.TypeValue
        public var data: Coinbase.DeveloperPlatform.SolanaSubscriptionPayloadData

        public init(payloadId: String, data: Coinbase.DeveloperPlatform.SolanaSubscriptionPayloadData) {
            self.payloadId = payloadId
            self.data = data
            self.type = .solanaSubscription
        }

        private init(payloadId: String, type: Coinbase.DeveloperPlatform.SolanaSubscriptionPayload.TypeValue, data: Coinbase.DeveloperPlatform.SolanaSubscriptionPayloadData) {
            self.payloadId = payloadId
            self.type = type
            self.data = data
        }
    }
}

extension Coinbase.DeveloperPlatform.SolanaSubscriptionPayload.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SolanaSubscriptionPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case solanaSubscription = "solana_subscription"
    }
}
