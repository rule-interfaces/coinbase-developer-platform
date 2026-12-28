import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EoaVaultRedeemFeesResponse: Hashable, Sendable, JSON.Coded {
        @Named("transactionHash")
        public var transactionHash: String

        public init(transactionHash: String) {
            self.transactionHash = transactionHash
        }
    }
}
