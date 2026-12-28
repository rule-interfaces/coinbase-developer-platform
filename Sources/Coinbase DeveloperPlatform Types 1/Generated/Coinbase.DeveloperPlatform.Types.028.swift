public import JSON

extension Coinbase.DeveloperPlatform {
    public enum DisbursementTarget: Hashable, Sendable, JSON.Coded {
        indirect case disbursementCoinbaseTarget(Coinbase.DeveloperPlatform.DisbursementCoinbaseTarget)
        indirect case disbursementWalletTarget(Coinbase.DeveloperPlatform.DisbursementWalletTarget)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.DisbursementTarget {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["address", "network"]) {
                    return .disbursementWalletTarget(try Coinbase.DeveloperPlatform.DisbursementWalletTarget.coder.parse(json: json))
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["coinbaseUserId"]) {
                    return .disbursementCoinbaseTarget(try Coinbase.DeveloperPlatform.DisbursementCoinbaseTarget.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disbursementCoinbaseTarget(let value): try Coinbase.DeveloperPlatform.DisbursementCoinbaseTarget.coder.json(value)
                case .disbursementWalletTarget(let value): try Coinbase.DeveloperPlatform.DisbursementWalletTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
