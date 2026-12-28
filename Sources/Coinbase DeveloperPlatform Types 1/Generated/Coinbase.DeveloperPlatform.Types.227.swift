public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolanaSubscriptionPayloadData: Hashable, Sendable, JSON.Coded {
        public var transaction: IETF.RFC.`4648`.Base64.Bytes

        public init(transaction: IETF.RFC.`4648`.Base64.Bytes) {
            self.transaction = transaction
        }
    }
}
