public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum CreateDepositDestinationRequest: Hashable, Sendable, JSON.Coded {
        indirect case createCryptoDepositDestinationRequest(Coinbase.DeveloperPlatform.CreateCryptoDepositDestinationRequest)
        indirect case createFiatDepositDestinationRequest(Coinbase.DeveloperPlatform.CreateFiatDepositDestinationRequest)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.CreateDepositDestinationRequest {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("crypto") {
                    return .createCryptoDepositDestinationRequest(try Coinbase.DeveloperPlatform.CreateCryptoDepositDestinationRequest.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("fiat") {
                    return .createFiatDepositDestinationRequest(try Coinbase.DeveloperPlatform.CreateFiatDepositDestinationRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createCryptoDepositDestinationRequest(let value): try Coinbase.DeveloperPlatform.CreateCryptoDepositDestinationRequest.coder.json(value)
                case .createFiatDepositDestinationRequest(let value): try Coinbase.DeveloperPlatform.CreateFiatDepositDestinationRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
