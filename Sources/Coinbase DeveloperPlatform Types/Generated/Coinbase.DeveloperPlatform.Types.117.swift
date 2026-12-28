import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402BatchSettlementVoucherPayload: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.X402BatchSettlementVoucherPayload.TypeValue
        @Named("channelConfig")
        public var channelConfig: Coinbase.DeveloperPlatform.X402BatchSettlementChannelConfig
        public var voucher: Coinbase.DeveloperPlatform.X402BatchSettlementVoucher

        public init(channelConfig: Coinbase.DeveloperPlatform.X402BatchSettlementChannelConfig, voucher: Coinbase.DeveloperPlatform.X402BatchSettlementVoucher) {
            self.channelConfig = channelConfig
            self.voucher = voucher
            self.type = .voucher
        }

        private init(
            type: Coinbase.DeveloperPlatform.X402BatchSettlementVoucherPayload.TypeValue,
            channelConfig: Coinbase.DeveloperPlatform.X402BatchSettlementChannelConfig,
            voucher: Coinbase.DeveloperPlatform.X402BatchSettlementVoucher
        ) {
            self.type = type
            self.channelConfig = channelConfig
            self.voucher = voucher
        }
    }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementVoucherPayload.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementVoucherPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case voucher
    }
}
