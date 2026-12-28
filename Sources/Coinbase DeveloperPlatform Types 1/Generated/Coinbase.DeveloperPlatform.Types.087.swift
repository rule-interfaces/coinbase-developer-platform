public import JSON

extension Coinbase.DeveloperPlatform {
    public enum PaymentSessionSource: Hashable, Sendable, JSON.Coded {
        indirect case paymentSourceWallet(Coinbase.DeveloperPlatform.PaymentSourceWallet)
        indirect case paymentSourceCoinbase(Coinbase.DeveloperPlatform.PaymentSourceCoinbase)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.PaymentSessionSource {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["address"]) { return .paymentSourceWallet(try Coinbase.DeveloperPlatform.PaymentSourceWallet.coder.parse(json: json)) }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["coinbaseUserId"]) {
                    return .paymentSourceCoinbase(try Coinbase.DeveloperPlatform.PaymentSourceCoinbase.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentSourceWallet(let value): try Coinbase.DeveloperPlatform.PaymentSourceWallet.coder.json(value)
                case .paymentSourceCoinbase(let value): try Coinbase.DeveloperPlatform.PaymentSourceCoinbase.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
