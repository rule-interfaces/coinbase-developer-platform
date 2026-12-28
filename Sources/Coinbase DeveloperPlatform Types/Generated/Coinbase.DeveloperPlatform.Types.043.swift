public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum X402PaymentRequirements: Hashable, Sendable, JSON.Coded {
        indirect case x402V2PaymentRequirements(Coinbase.DeveloperPlatform.X402V2PaymentRequirements)
        indirect case x402V1PaymentRequirements(Coinbase.DeveloperPlatform.X402V1PaymentRequirements)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.X402PaymentRequirements {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scheme"] == .string("exact") { return .x402V1PaymentRequirements(try Coinbase.DeveloperPlatform.X402V1PaymentRequirements.coder.parse(json: json)) }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["scheme", "network", "asset", "amount", "payTo", "maxTimeoutSeconds"]) {
                    return .x402V2PaymentRequirements(try Coinbase.DeveloperPlatform.X402V2PaymentRequirements.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .x402V2PaymentRequirements(let value): try Coinbase.DeveloperPlatform.X402V2PaymentRequirements.coder.json(value)
                case .x402V1PaymentRequirements(let value): try Coinbase.DeveloperPlatform.X402V1PaymentRequirements.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
