public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum DepositDestination: Hashable, Sendable, JSON.Coded {
        indirect case cryptoDepositDestination(Coinbase.DeveloperPlatform.CryptoDepositDestination)
        indirect case fiatDepositDestination(Coinbase.DeveloperPlatform.FiatDepositDestination)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.DepositDestination {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("crypto") { return .cryptoDepositDestination(try Coinbase.DeveloperPlatform.CryptoDepositDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("fiat") { return .fiatDepositDestination(try Coinbase.DeveloperPlatform.FiatDepositDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cryptoDepositDestination(let value): try Coinbase.DeveloperPlatform.CryptoDepositDestination.coder.json(value)
                case .fiatDepositDestination(let value): try Coinbase.DeveloperPlatform.FiatDepositDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
