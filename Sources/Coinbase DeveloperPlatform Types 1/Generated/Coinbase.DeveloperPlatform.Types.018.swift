public import JSON

extension Coinbase.DeveloperPlatform {
    public enum RefundSource: Hashable, Sendable, JSON.Coded {
        indirect case transfersAccount(Coinbase.DeveloperPlatform.TransfersAccount)
        indirect case refundWallet(Coinbase.DeveloperPlatform.RefundWallet)
        indirect case refundCoinbase(Coinbase.DeveloperPlatform.RefundCoinbase)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.RefundSource {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["accountId", "asset"]) { return .transfersAccount(try Coinbase.DeveloperPlatform.TransfersAccount.coder.parse(json: json)) }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["coinbaseUserId", "asset"]) { return .refundCoinbase(try Coinbase.DeveloperPlatform.RefundCoinbase.coder.parse(json: json)) }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["address"]) { return .refundWallet(try Coinbase.DeveloperPlatform.RefundWallet.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .transfersAccount(let value): try Coinbase.DeveloperPlatform.TransfersAccount.coder.json(value)
                case .refundWallet(let value): try Coinbase.DeveloperPlatform.RefundWallet.coder.json(value)
                case .refundCoinbase(let value): try Coinbase.DeveloperPlatform.RefundCoinbase.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
