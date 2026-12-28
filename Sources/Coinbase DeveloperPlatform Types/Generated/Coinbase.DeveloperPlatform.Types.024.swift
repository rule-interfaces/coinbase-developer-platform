public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum X402PaymentPayload: Hashable, Sendable, JSON.Coded {
        indirect case x402V2PaymentPayload(Coinbase.DeveloperPlatform.X402V2PaymentPayload)
        indirect case x402V1PaymentPayload(Coinbase.DeveloperPlatform.X402V1PaymentPayload)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.X402PaymentPayload {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scheme"] == .string("exact") { return .x402V1PaymentPayload(try Coinbase.DeveloperPlatform.X402V1PaymentPayload.coder.parse(json: json)) }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["x402Version", "accepted", "payload"]) {
                    return .x402V2PaymentPayload(try Coinbase.DeveloperPlatform.X402V2PaymentPayload.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .x402V2PaymentPayload(let value): try Coinbase.DeveloperPlatform.X402V2PaymentPayload.coder.json(value)
                case .x402V1PaymentPayload(let value): try Coinbase.DeveloperPlatform.X402V1PaymentPayload.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
