import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402BatchSettlementVoucher: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String
        @Named("maxClaimableAmount")
        public var maxClaimableAmount: String
        public var signature: String

        public init(channelId: String, maxClaimableAmount: String, signature: String) {
            self.channelId = channelId
            self.maxClaimableAmount = maxClaimableAmount
            self.signature = signature
        }
    }
}
