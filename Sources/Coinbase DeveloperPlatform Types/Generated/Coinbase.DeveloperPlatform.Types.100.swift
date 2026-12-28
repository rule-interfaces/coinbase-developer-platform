public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum OnchainSignaturePayload: Hashable, Sendable, JSON.Coded {
        indirect case eip3009Payload(Coinbase.DeveloperPlatform.EIP3009Payload)
        indirect case permit2Payload(Coinbase.DeveloperPlatform.Permit2Payload)
        indirect case erc20ApprovalPayload(Coinbase.DeveloperPlatform.Erc20ApprovalPayload)
        indirect case spendPermissionPayload(Coinbase.DeveloperPlatform.SpendPermissionPayload)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.OnchainSignaturePayload {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("eip3009") { return .eip3009Payload(try Coinbase.DeveloperPlatform.EIP3009Payload.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("permit2") { return .permit2Payload(try Coinbase.DeveloperPlatform.Permit2Payload.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("erc20_approval") { return .erc20ApprovalPayload(try Coinbase.DeveloperPlatform.Erc20ApprovalPayload.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("spend_permission") { return .spendPermissionPayload(try Coinbase.DeveloperPlatform.SpendPermissionPayload.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eip3009Payload(let value): try Coinbase.DeveloperPlatform.EIP3009Payload.coder.json(value)
                case .permit2Payload(let value): try Coinbase.DeveloperPlatform.Permit2Payload.coder.json(value)
                case .erc20ApprovalPayload(let value): try Coinbase.DeveloperPlatform.Erc20ApprovalPayload.coder.json(value)
                case .spendPermissionPayload(let value): try Coinbase.DeveloperPlatform.SpendPermissionPayload.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
