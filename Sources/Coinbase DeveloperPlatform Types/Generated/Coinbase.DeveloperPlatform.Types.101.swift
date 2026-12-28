public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum RevocationPayload: Hashable, Sendable, JSON.Coded {
        indirect case eip2612Payload(Coinbase.DeveloperPlatform.EIP2612Payload)
        indirect case permit2AllowancePayload(Coinbase.DeveloperPlatform.Permit2AllowancePayload)
        indirect case erc20ApprovalPayload(Coinbase.DeveloperPlatform.Erc20ApprovalPayload)
        indirect case solanaSubscriptionPayload(Coinbase.DeveloperPlatform.SolanaSubscriptionPayload)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.RevocationPayload {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("eip2612") { return .eip2612Payload(try Coinbase.DeveloperPlatform.EIP2612Payload.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("permit2") { return .permit2AllowancePayload(try Coinbase.DeveloperPlatform.Permit2AllowancePayload.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("erc20_approval") { return .erc20ApprovalPayload(try Coinbase.DeveloperPlatform.Erc20ApprovalPayload.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solana_subscription") {
                    return .solanaSubscriptionPayload(try Coinbase.DeveloperPlatform.SolanaSubscriptionPayload.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eip2612Payload(let value): try Coinbase.DeveloperPlatform.EIP2612Payload.coder.json(value)
                case .permit2AllowancePayload(let value): try Coinbase.DeveloperPlatform.Permit2AllowancePayload.coder.json(value)
                case .erc20ApprovalPayload(let value): try Coinbase.DeveloperPlatform.Erc20ApprovalPayload.coder.json(value)
                case .solanaSubscriptionPayload(let value): try Coinbase.DeveloperPlatform.SolanaSubscriptionPayload.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
