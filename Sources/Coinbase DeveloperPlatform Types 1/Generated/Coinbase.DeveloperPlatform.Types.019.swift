public import JSON

extension Coinbase.DeveloperPlatform {
    public enum PaymentSessionTarget: Hashable, Sendable, JSON.Coded {
        indirect case paymentTargetWallet(Coinbase.DeveloperPlatform.PaymentTargetWallet)
        indirect case transfersAccount(Coinbase.DeveloperPlatform.TransfersAccount)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.PaymentSessionTarget {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["accountId", "asset"]) { return .transfersAccount(try Coinbase.DeveloperPlatform.TransfersAccount.coder.parse(json: json)) }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["address"]) { return .paymentTargetWallet(try Coinbase.DeveloperPlatform.PaymentTargetWallet.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentTargetWallet(let value): try Coinbase.DeveloperPlatform.PaymentTargetWallet.coder.json(value)
                case .transfersAccount(let value): try Coinbase.DeveloperPlatform.TransfersAccount.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
