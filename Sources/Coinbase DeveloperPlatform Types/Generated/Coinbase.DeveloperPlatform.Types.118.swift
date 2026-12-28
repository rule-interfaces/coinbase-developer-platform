import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402BatchSettlementRefundPayload: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.X402BatchSettlementRefundPayload.TypeValue
        @Named("channelConfig")
        public var channelConfig: Coinbase.DeveloperPlatform.X402BatchSettlementChannelConfig
        public var voucher: Coinbase.DeveloperPlatform.X402BatchSettlementVoucher
        public var amount: String?
        @Named("refundNonce")
        public var refundNonce: String?
        public var claims: [Coinbase.DeveloperPlatform.X402BatchSettlementClaim]?
        @Named("refundAuthorizerSignature")
        public var refundAuthorizerSignature: String?
        @Named("claimAuthorizerSignature")
        public var claimAuthorizerSignature: String?

        public init(
            channelConfig: Coinbase.DeveloperPlatform.X402BatchSettlementChannelConfig,
            voucher: Coinbase.DeveloperPlatform.X402BatchSettlementVoucher,
            amount: String? = nil,
            refundNonce: String? = nil,
            claims: [Coinbase.DeveloperPlatform.X402BatchSettlementClaim]? = nil,
            refundAuthorizerSignature: String? = nil,
            claimAuthorizerSignature: String? = nil
        ) {
            self.channelConfig = channelConfig
            self.voucher = voucher
            self.amount = amount
            self.refundNonce = refundNonce
            self.claims = claims
            self.refundAuthorizerSignature = refundAuthorizerSignature
            self.claimAuthorizerSignature = claimAuthorizerSignature
            self.type = .refund
        }

        private init(
            type: Coinbase.DeveloperPlatform.X402BatchSettlementRefundPayload.TypeValue,
            channelConfig: Coinbase.DeveloperPlatform.X402BatchSettlementChannelConfig,
            voucher: Coinbase.DeveloperPlatform.X402BatchSettlementVoucher,
            amount: String?,
            refundNonce: String?,
            claims: [Coinbase.DeveloperPlatform.X402BatchSettlementClaim]?,
            refundAuthorizerSignature: String?,
            claimAuthorizerSignature: String?
        ) {
            self.type = type
            self.channelConfig = channelConfig
            self.voucher = voucher
            self.amount = amount
            self.refundNonce = refundNonce
            self.claims = claims
            self.refundAuthorizerSignature = refundAuthorizerSignature
            self.claimAuthorizerSignature = claimAuthorizerSignature
        }
    }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementRefundPayload.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementRefundPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refund
    }
}
