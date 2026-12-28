public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum X402BatchSettlementEvmPayload: Hashable, Sendable, JSON.Coded {
        indirect case x402BatchSettlementDepositPayload(Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload)
        indirect case x402BatchSettlementVoucherPayload(Coinbase.DeveloperPlatform.X402BatchSettlementVoucherPayload)
        indirect case x402BatchSettlementRefundPayload(Coinbase.DeveloperPlatform.X402BatchSettlementRefundPayload)
        indirect case x402BatchSettlementClaimPayload(Coinbase.DeveloperPlatform.X402BatchSettlementClaimPayload)
        indirect case x402BatchSettlementSettlePayload(Coinbase.DeveloperPlatform.X402BatchSettlementSettlePayload)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.X402BatchSettlementEvmPayload {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("deposit") {
                    return .x402BatchSettlementDepositPayload(try Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("voucher") {
                    return .x402BatchSettlementVoucherPayload(try Coinbase.DeveloperPlatform.X402BatchSettlementVoucherPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("refund") {
                    return .x402BatchSettlementRefundPayload(try Coinbase.DeveloperPlatform.X402BatchSettlementRefundPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("settle") {
                    return .x402BatchSettlementSettlePayload(try Coinbase.DeveloperPlatform.X402BatchSettlementSettlePayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("claim") {
                    return .x402BatchSettlementClaimPayload(try Coinbase.DeveloperPlatform.X402BatchSettlementClaimPayload.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .x402BatchSettlementDepositPayload(let value): try Coinbase.DeveloperPlatform.X402BatchSettlementDepositPayload.coder.json(value)
                case .x402BatchSettlementVoucherPayload(let value): try Coinbase.DeveloperPlatform.X402BatchSettlementVoucherPayload.coder.json(value)
                case .x402BatchSettlementRefundPayload(let value): try Coinbase.DeveloperPlatform.X402BatchSettlementRefundPayload.coder.json(value)
                case .x402BatchSettlementClaimPayload(let value): try Coinbase.DeveloperPlatform.X402BatchSettlementClaimPayload.coder.json(value)
                case .x402BatchSettlementSettlePayload(let value): try Coinbase.DeveloperPlatform.X402BatchSettlementSettlePayload.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
