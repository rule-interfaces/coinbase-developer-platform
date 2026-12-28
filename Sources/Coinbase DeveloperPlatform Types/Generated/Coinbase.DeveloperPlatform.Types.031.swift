public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum Rule: Hashable, Sendable, JSON.Coded {
        indirect case signEvmTransactionRule(Coinbase.DeveloperPlatform.SignEvmTransactionRule)
        indirect case sendEvmTransactionRule(Coinbase.DeveloperPlatform.SendEvmTransactionRule)
        indirect case signEvmMessageRule(Coinbase.DeveloperPlatform.SignEvmMessageRule)
        indirect case signEvmTypedDataRule(Coinbase.DeveloperPlatform.SignEvmTypedDataRule)
        indirect case signSolTransactionRule(Coinbase.DeveloperPlatform.SignSolTransactionRule)
        indirect case sendSolTransactionRule(Coinbase.DeveloperPlatform.SendSolTransactionRule)
        indirect case signSolMessageRule(Coinbase.DeveloperPlatform.SignSolMessageRule)
        indirect case signEvmHashRule(Coinbase.DeveloperPlatform.SignEvmHashRule)
        indirect case prepareUserOperationRule(Coinbase.DeveloperPlatform.PrepareUserOperationRule)
        indirect case sendUserOperationRule(Coinbase.DeveloperPlatform.SendUserOperationRule)
        indirect case signEndUserEvmTransactionRule(Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule)
        indirect case sendEndUserEvmTransactionRule(Coinbase.DeveloperPlatform.SendEndUserEvmTransactionRule)
        indirect case signEndUserEvmMessageRule(Coinbase.DeveloperPlatform.SignEndUserEvmMessageRule)
        indirect case signEndUserEvmTypedDataRule(Coinbase.DeveloperPlatform.SignEndUserEvmTypedDataRule)
        indirect case signEndUserEvmHashRule(Coinbase.DeveloperPlatform.SignEndUserEvmHashRule)
        indirect case signEndUserSolTransactionRule(Coinbase.DeveloperPlatform.SignEndUserSolTransactionRule)
        indirect case sendEndUserSolTransactionRule(Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule)
        indirect case signEndUserSolMessageRule(Coinbase.DeveloperPlatform.SignEndUserSolMessageRule)
        indirect case sendEndUserEvmAssetRule(Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule)
        indirect case sendEndUserSolAssetRule(Coinbase.DeveloperPlatform.SendEndUserSolAssetRule)
        indirect case sendEndUserOperationRule(Coinbase.DeveloperPlatform.SendEndUserOperationRule)
        indirect case createEndUserEvmSwapRule(Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule)
        indirect case transferRule(Coinbase.DeveloperPlatform.TransferRule)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.Rule {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operation"] == .string("signEvmTransaction") {
                    return .signEvmTransactionRule(try Coinbase.DeveloperPlatform.SignEvmTransactionRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendEvmTransaction") {
                    return .sendEvmTransactionRule(try Coinbase.DeveloperPlatform.SendEvmTransactionRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEvmMessage") { return .signEvmMessageRule(try Coinbase.DeveloperPlatform.SignEvmMessageRule.coder.parse(json: json)) }
                if json.isObject && json["operation"] == .string("signEvmTypedData") { return .signEvmTypedDataRule(try Coinbase.DeveloperPlatform.SignEvmTypedDataRule.coder.parse(json: json)) }
                if json.isObject && json["operation"] == .string("signSolTransaction") {
                    return .signSolTransactionRule(try Coinbase.DeveloperPlatform.SignSolTransactionRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendSolTransaction") {
                    return .sendSolTransactionRule(try Coinbase.DeveloperPlatform.SendSolTransactionRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signSolMessage") { return .signSolMessageRule(try Coinbase.DeveloperPlatform.SignSolMessageRule.coder.parse(json: json)) }
                if json.isObject && json["operation"] == .string("prepareUserOperation") {
                    return .prepareUserOperationRule(try Coinbase.DeveloperPlatform.PrepareUserOperationRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendUserOperation") { return .sendUserOperationRule(try Coinbase.DeveloperPlatform.SendUserOperationRule.coder.parse(json: json)) }
                if json.isObject && json["operation"] == .string("signEndUserEvmTransaction") {
                    return .signEndUserEvmTransactionRule(try Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendEndUserEvmTransaction") {
                    return .sendEndUserEvmTransactionRule(try Coinbase.DeveloperPlatform.SendEndUserEvmTransactionRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEndUserEvmMessage") {
                    return .signEndUserEvmMessageRule(try Coinbase.DeveloperPlatform.SignEndUserEvmMessageRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEndUserEvmTypedData") {
                    return .signEndUserEvmTypedDataRule(try Coinbase.DeveloperPlatform.SignEndUserEvmTypedDataRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEndUserSolTransaction") {
                    return .signEndUserSolTransactionRule(try Coinbase.DeveloperPlatform.SignEndUserSolTransactionRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendEndUserSolTransaction") {
                    return .sendEndUserSolTransactionRule(try Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEndUserSolMessage") {
                    return .signEndUserSolMessageRule(try Coinbase.DeveloperPlatform.SignEndUserSolMessageRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendEndUserEvmAsset") {
                    return .sendEndUserEvmAssetRule(try Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendEndUserSolAsset") {
                    return .sendEndUserSolAssetRule(try Coinbase.DeveloperPlatform.SendEndUserSolAssetRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendEndUserOperation") {
                    return .sendEndUserOperationRule(try Coinbase.DeveloperPlatform.SendEndUserOperationRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("createEndUserEvmSwap") {
                    return .createEndUserEvmSwapRule(try Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("transfer") { return .transferRule(try Coinbase.DeveloperPlatform.TransferRule.coder.parse(json: json)) }
                if json.isObject && json["operation"] == .string("signEvmHash") { return .signEvmHashRule(try Coinbase.DeveloperPlatform.SignEvmHashRule.coder.parse(json: json)) }
                if json.isObject && json["operation"] == .string("signEndUserEvmHash") {
                    return .signEndUserEvmHashRule(try Coinbase.DeveloperPlatform.SignEndUserEvmHashRule.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .signEvmTransactionRule(let value): try Coinbase.DeveloperPlatform.SignEvmTransactionRule.coder.json(value)
                case .sendEvmTransactionRule(let value): try Coinbase.DeveloperPlatform.SendEvmTransactionRule.coder.json(value)
                case .signEvmMessageRule(let value): try Coinbase.DeveloperPlatform.SignEvmMessageRule.coder.json(value)
                case .signEvmTypedDataRule(let value): try Coinbase.DeveloperPlatform.SignEvmTypedDataRule.coder.json(value)
                case .signSolTransactionRule(let value): try Coinbase.DeveloperPlatform.SignSolTransactionRule.coder.json(value)
                case .sendSolTransactionRule(let value): try Coinbase.DeveloperPlatform.SendSolTransactionRule.coder.json(value)
                case .signSolMessageRule(let value): try Coinbase.DeveloperPlatform.SignSolMessageRule.coder.json(value)
                case .signEvmHashRule(let value): try Coinbase.DeveloperPlatform.SignEvmHashRule.coder.json(value)
                case .prepareUserOperationRule(let value): try Coinbase.DeveloperPlatform.PrepareUserOperationRule.coder.json(value)
                case .sendUserOperationRule(let value): try Coinbase.DeveloperPlatform.SendUserOperationRule.coder.json(value)
                case .signEndUserEvmTransactionRule(let value): try Coinbase.DeveloperPlatform.SignEndUserEvmTransactionRule.coder.json(value)
                case .sendEndUserEvmTransactionRule(let value): try Coinbase.DeveloperPlatform.SendEndUserEvmTransactionRule.coder.json(value)
                case .signEndUserEvmMessageRule(let value): try Coinbase.DeveloperPlatform.SignEndUserEvmMessageRule.coder.json(value)
                case .signEndUserEvmTypedDataRule(let value): try Coinbase.DeveloperPlatform.SignEndUserEvmTypedDataRule.coder.json(value)
                case .signEndUserEvmHashRule(let value): try Coinbase.DeveloperPlatform.SignEndUserEvmHashRule.coder.json(value)
                case .signEndUserSolTransactionRule(let value): try Coinbase.DeveloperPlatform.SignEndUserSolTransactionRule.coder.json(value)
                case .sendEndUserSolTransactionRule(let value): try Coinbase.DeveloperPlatform.SendEndUserSolTransactionRule.coder.json(value)
                case .signEndUserSolMessageRule(let value): try Coinbase.DeveloperPlatform.SignEndUserSolMessageRule.coder.json(value)
                case .sendEndUserEvmAssetRule(let value): try Coinbase.DeveloperPlatform.SendEndUserEvmAssetRule.coder.json(value)
                case .sendEndUserSolAssetRule(let value): try Coinbase.DeveloperPlatform.SendEndUserSolAssetRule.coder.json(value)
                case .sendEndUserOperationRule(let value): try Coinbase.DeveloperPlatform.SendEndUserOperationRule.coder.json(value)
                case .createEndUserEvmSwapRule(let value): try Coinbase.DeveloperPlatform.CreateEndUserEvmSwapRule.coder.json(value)
                case .transferRule(let value): try Coinbase.DeveloperPlatform.TransferRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
