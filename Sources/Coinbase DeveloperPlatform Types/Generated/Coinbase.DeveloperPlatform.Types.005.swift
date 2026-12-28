public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum TransferTarget: Hashable, Sendable, JSON.Coded {
        indirect case transfersAccount(Coinbase.DeveloperPlatform.TransfersAccount)
        indirect case paymentMethod(Coinbase.DeveloperPlatform.PaymentMethod)
        indirect case onchainAddress(Coinbase.DeveloperPlatform.OnchainAddress)
        indirect case emailInstrument(Coinbase.DeveloperPlatform.EmailInstrument)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.TransferTarget {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["address", "network", "asset"]) {
                    return .onchainAddress(try Coinbase.DeveloperPlatform.OnchainAddress.coder.parse(json: json))
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["accountId", "asset"]) { return .transfersAccount(try Coinbase.DeveloperPlatform.TransfersAccount.coder.parse(json: json)) }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["paymentMethodId", "asset"]) { return .paymentMethod(try Coinbase.DeveloperPlatform.PaymentMethod.coder.parse(json: json)) }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["email", "asset"]) { return .emailInstrument(try Coinbase.DeveloperPlatform.EmailInstrument.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .transfersAccount(let value): try Coinbase.DeveloperPlatform.TransfersAccount.coder.json(value)
                case .paymentMethod(let value): try Coinbase.DeveloperPlatform.PaymentMethod.coder.json(value)
                case .onchainAddress(let value): try Coinbase.DeveloperPlatform.OnchainAddress.coder.json(value)
                case .emailInstrument(let value): try Coinbase.DeveloperPlatform.EmailInstrument.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
