public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum SimulatePoliciesRequest: Hashable, Sendable, JSON.Coded {
        indirect case signEvmTransactionSimulationInput(Coinbase.DeveloperPlatform.SignEvmTransactionSimulationInput)
        indirect case sendEvmTransactionSimulationInput(Coinbase.DeveloperPlatform.SendEvmTransactionSimulationInput)
        indirect case signEvmHashSimulationInput(Coinbase.DeveloperPlatform.SignEvmHashSimulationInput)
        indirect case signEvmMessageSimulationInput(Coinbase.DeveloperPlatform.SignEvmMessageSimulationInput)
        indirect case signEvmTypedDataSimulationInput(Coinbase.DeveloperPlatform.SignEvmTypedDataSimulationInput)
        indirect case prepareUserOperationSimulationInput(Coinbase.DeveloperPlatform.PrepareUserOperationSimulationInput)
        indirect case sendUserOperationSimulationInput(Coinbase.DeveloperPlatform.SendUserOperationSimulationInput)
        indirect case signSolTransactionSimulationInput(Coinbase.DeveloperPlatform.SignSolTransactionSimulationInput)
        indirect case sendSolTransactionSimulationInput(Coinbase.DeveloperPlatform.SendSolTransactionSimulationInput)
        indirect case signSolMessageSimulationInput(Coinbase.DeveloperPlatform.SignSolMessageSimulationInput)
        indirect case signEndUserEvmHashSimulationInput(Coinbase.DeveloperPlatform.SignEndUserEvmHashSimulationInput)
        indirect case signEndUserEvmTransactionSimulationInput(Coinbase.DeveloperPlatform.SignEndUserEvmTransactionSimulationInput)
        indirect case sendEndUserEvmTransactionSimulationInput(Coinbase.DeveloperPlatform.SendEndUserEvmTransactionSimulationInput)
        indirect case signEndUserEvmMessageSimulationInput(Coinbase.DeveloperPlatform.SignEndUserEvmMessageSimulationInput)
        indirect case signEndUserEvmTypedDataSimulationInput(Coinbase.DeveloperPlatform.SignEndUserEvmTypedDataSimulationInput)
        indirect case sendEndUserOperationSimulationInput(Coinbase.DeveloperPlatform.SendEndUserOperationSimulationInput)
        indirect case signEndUserSolTransactionSimulationInput(Coinbase.DeveloperPlatform.SignEndUserSolTransactionSimulationInput)
        indirect case sendEndUserSolTransactionSimulationInput(Coinbase.DeveloperPlatform.SendEndUserSolTransactionSimulationInput)
        indirect case signEndUserSolMessageSimulationInput(Coinbase.DeveloperPlatform.SignEndUserSolMessageSimulationInput)
        indirect case sendEndUserEvmAssetSimulationInput(Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput)
        indirect case sendEndUserSolAssetSimulationInput(Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput)
        indirect case createEndUserEvmSwapSimulationInput(Coinbase.DeveloperPlatform.CreateEndUserEvmSwapSimulationInput)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.SimulatePoliciesRequest {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operation"] == .string("sendEndUserEvmAsset") && json["asset"] == .string("usdc") {
                    return .sendEndUserEvmAssetSimulationInput(try Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendEndUserSolAsset") && json["asset"] == .string("usdc") {
                    return .sendEndUserSolAssetSimulationInput(try Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("createEndUserEvmSwap") {
                    return .createEndUserEvmSwapSimulationInput(try Coinbase.DeveloperPlatform.CreateEndUserEvmSwapSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEvmTypedData") {
                    return .signEvmTypedDataSimulationInput(try Coinbase.DeveloperPlatform.SignEvmTypedDataSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendEndUserOperation") {
                    return .sendEndUserOperationSimulationInput(try Coinbase.DeveloperPlatform.SendEndUserOperationSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendEndUserEvmTransaction") {
                    return .sendEndUserEvmTransactionSimulationInput(try Coinbase.DeveloperPlatform.SendEndUserEvmTransactionSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendEndUserSolTransaction") {
                    return .sendEndUserSolTransactionSimulationInput(try Coinbase.DeveloperPlatform.SendEndUserSolTransactionSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendEvmTransaction") {
                    return .sendEvmTransactionSimulationInput(try Coinbase.DeveloperPlatform.SendEvmTransactionSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("prepareUserOperation") {
                    return .prepareUserOperationSimulationInput(try Coinbase.DeveloperPlatform.PrepareUserOperationSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEndUserEvmHash") {
                    return .signEndUserEvmHashSimulationInput(try Coinbase.DeveloperPlatform.SignEndUserEvmHashSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEndUserEvmTransaction") {
                    return .signEndUserEvmTransactionSimulationInput(try Coinbase.DeveloperPlatform.SignEndUserEvmTransactionSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEndUserEvmMessage") {
                    return .signEndUserEvmMessageSimulationInput(try Coinbase.DeveloperPlatform.SignEndUserEvmMessageSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEndUserEvmTypedData") {
                    return .signEndUserEvmTypedDataSimulationInput(try Coinbase.DeveloperPlatform.SignEndUserEvmTypedDataSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEndUserSolTransaction") {
                    return .signEndUserSolTransactionSimulationInput(try Coinbase.DeveloperPlatform.SignEndUserSolTransactionSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEndUserSolMessage") {
                    return .signEndUserSolMessageSimulationInput(try Coinbase.DeveloperPlatform.SignEndUserSolMessageSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEvmTransaction") {
                    return .signEvmTransactionSimulationInput(try Coinbase.DeveloperPlatform.SignEvmTransactionSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEvmHash") {
                    return .signEvmHashSimulationInput(try Coinbase.DeveloperPlatform.SignEvmHashSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signEvmMessage") {
                    return .signEvmMessageSimulationInput(try Coinbase.DeveloperPlatform.SignEvmMessageSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendUserOperation") {
                    return .sendUserOperationSimulationInput(try Coinbase.DeveloperPlatform.SendUserOperationSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signSolTransaction") {
                    return .signSolTransactionSimulationInput(try Coinbase.DeveloperPlatform.SignSolTransactionSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("sendSolTransaction") {
                    return .sendSolTransactionSimulationInput(try Coinbase.DeveloperPlatform.SendSolTransactionSimulationInput.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("signSolMessage") {
                    return .signSolMessageSimulationInput(try Coinbase.DeveloperPlatform.SignSolMessageSimulationInput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .signEvmTransactionSimulationInput(let value): try Coinbase.DeveloperPlatform.SignEvmTransactionSimulationInput.coder.json(value)
                case .sendEvmTransactionSimulationInput(let value): try Coinbase.DeveloperPlatform.SendEvmTransactionSimulationInput.coder.json(value)
                case .signEvmHashSimulationInput(let value): try Coinbase.DeveloperPlatform.SignEvmHashSimulationInput.coder.json(value)
                case .signEvmMessageSimulationInput(let value): try Coinbase.DeveloperPlatform.SignEvmMessageSimulationInput.coder.json(value)
                case .signEvmTypedDataSimulationInput(let value): try Coinbase.DeveloperPlatform.SignEvmTypedDataSimulationInput.coder.json(value)
                case .prepareUserOperationSimulationInput(let value): try Coinbase.DeveloperPlatform.PrepareUserOperationSimulationInput.coder.json(value)
                case .sendUserOperationSimulationInput(let value): try Coinbase.DeveloperPlatform.SendUserOperationSimulationInput.coder.json(value)
                case .signSolTransactionSimulationInput(let value): try Coinbase.DeveloperPlatform.SignSolTransactionSimulationInput.coder.json(value)
                case .sendSolTransactionSimulationInput(let value): try Coinbase.DeveloperPlatform.SendSolTransactionSimulationInput.coder.json(value)
                case .signSolMessageSimulationInput(let value): try Coinbase.DeveloperPlatform.SignSolMessageSimulationInput.coder.json(value)
                case .signEndUserEvmHashSimulationInput(let value): try Coinbase.DeveloperPlatform.SignEndUserEvmHashSimulationInput.coder.json(value)
                case .signEndUserEvmTransactionSimulationInput(let value): try Coinbase.DeveloperPlatform.SignEndUserEvmTransactionSimulationInput.coder.json(value)
                case .sendEndUserEvmTransactionSimulationInput(let value): try Coinbase.DeveloperPlatform.SendEndUserEvmTransactionSimulationInput.coder.json(value)
                case .signEndUserEvmMessageSimulationInput(let value): try Coinbase.DeveloperPlatform.SignEndUserEvmMessageSimulationInput.coder.json(value)
                case .signEndUserEvmTypedDataSimulationInput(let value): try Coinbase.DeveloperPlatform.SignEndUserEvmTypedDataSimulationInput.coder.json(value)
                case .sendEndUserOperationSimulationInput(let value): try Coinbase.DeveloperPlatform.SendEndUserOperationSimulationInput.coder.json(value)
                case .signEndUserSolTransactionSimulationInput(let value): try Coinbase.DeveloperPlatform.SignEndUserSolTransactionSimulationInput.coder.json(value)
                case .sendEndUserSolTransactionSimulationInput(let value): try Coinbase.DeveloperPlatform.SendEndUserSolTransactionSimulationInput.coder.json(value)
                case .signEndUserSolMessageSimulationInput(let value): try Coinbase.DeveloperPlatform.SignEndUserSolMessageSimulationInput.coder.json(value)
                case .sendEndUserEvmAssetSimulationInput(let value): try Coinbase.DeveloperPlatform.SendEndUserEvmAssetSimulationInput.coder.json(value)
                case .sendEndUserSolAssetSimulationInput(let value): try Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput.coder.json(value)
                case .createEndUserEvmSwapSimulationInput(let value): try Coinbase.DeveloperPlatform.CreateEndUserEvmSwapSimulationInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
