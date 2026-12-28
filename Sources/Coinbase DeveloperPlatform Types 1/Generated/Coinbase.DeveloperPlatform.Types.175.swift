public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402ExactSolanaPayload: Hashable, Sendable, JSON.Coded {
        public var transaction: String

        public init(transaction: String) {
            self.transaction = transaction
        }
    }
}
