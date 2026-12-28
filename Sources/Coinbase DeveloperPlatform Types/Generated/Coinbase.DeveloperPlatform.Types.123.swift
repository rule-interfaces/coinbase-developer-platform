import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402BatchSettlementClaim: Hashable, Sendable, JSON.Coded {
        public var voucher: Coinbase.DeveloperPlatform.X402BatchSettlementClaim.Voucher
        public var signature: String
        @Named("totalClaimed")
        public var totalClaimed: String

        public init(voucher: Coinbase.DeveloperPlatform.X402BatchSettlementClaim.Voucher, signature: String, totalClaimed: String) {
            self.voucher = voucher
            self.signature = signature
            self.totalClaimed = totalClaimed
        }
    }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementClaim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Voucher: Hashable, Sendable, JSON.Coded {
        public var channel: Coinbase.DeveloperPlatform.X402BatchSettlementChannelConfig
        @Named("maxClaimableAmount")
        public var maxClaimableAmount: String

        public init(channel: Coinbase.DeveloperPlatform.X402BatchSettlementChannelConfig, maxClaimableAmount: String) {
            self.channel = channel
            self.maxClaimableAmount = maxClaimableAmount
        }
    }
}
