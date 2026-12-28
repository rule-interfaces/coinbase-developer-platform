public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum PolicyCriterion: Hashable, Sendable, JSON.Coded {
        indirect case ethValueCriterion(Coinbase.DeveloperPlatform.EthValueCriterion)
        indirect case evmAddressCriterion(Coinbase.DeveloperPlatform.EvmAddressCriterion)
        indirect case evmNetworkCriterion(Coinbase.DeveloperPlatform.EvmNetworkCriterion)
        indirect case evmDataCriterion(Coinbase.DeveloperPlatform.EvmDataCriterion)
        indirect case evmMessageCriterion(Coinbase.DeveloperPlatform.EvmMessageCriterion)
        indirect case signEvmTypedDataFieldCriterion(Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion)
        indirect case signEvmTypedDataVerifyingContractCriterion(Coinbase.DeveloperPlatform.SignEvmTypedDataVerifyingContractCriterion)
        indirect case netUsdChangeCriterion(Coinbase.DeveloperPlatform.NetUSDChangeCriterion)
        indirect case solAddressCriterion(Coinbase.DeveloperPlatform.SolAddressCriterion)
        indirect case solValueCriterion(Coinbase.DeveloperPlatform.SolValueCriterion)
        indirect case splAddressCriterion(Coinbase.DeveloperPlatform.SplAddressCriterion)
        indirect case splValueCriterion(Coinbase.DeveloperPlatform.SplValueCriterion)
        indirect case mintAddressCriterion(Coinbase.DeveloperPlatform.MintAddressCriterion)
        indirect case solDataCriterion(Coinbase.DeveloperPlatform.SolDataCriterion)
        indirect case solMessageCriterion(Coinbase.DeveloperPlatform.SolMessageCriterion)
        indirect case programIdCriterion(Coinbase.DeveloperPlatform.ProgramIdCriterion)
        indirect case solNetworkCriterion(Coinbase.DeveloperPlatform.SolNetworkCriterion)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.PolicyCriterion {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ethValue") { return .ethValueCriterion(try Coinbase.DeveloperPlatform.EthValueCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmAddress") { return .evmAddressCriterion(try Coinbase.DeveloperPlatform.EvmAddressCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmNetwork") { return .evmNetworkCriterion(try Coinbase.DeveloperPlatform.EvmNetworkCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmData") { return .evmDataCriterion(try Coinbase.DeveloperPlatform.EvmDataCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmTypedDataField") {
                    return .signEvmTypedDataFieldCriterion(try Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("evmTypedDataVerifyingContract") {
                    return .signEvmTypedDataVerifyingContractCriterion(try Coinbase.DeveloperPlatform.SignEvmTypedDataVerifyingContractCriterion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("netUSDChange") { return .netUsdChangeCriterion(try Coinbase.DeveloperPlatform.NetUSDChangeCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solAddress") { return .solAddressCriterion(try Coinbase.DeveloperPlatform.SolAddressCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solValue") { return .solValueCriterion(try Coinbase.DeveloperPlatform.SolValueCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splAddress") { return .splAddressCriterion(try Coinbase.DeveloperPlatform.SplAddressCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splValue") { return .splValueCriterion(try Coinbase.DeveloperPlatform.SplValueCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mintAddress") { return .mintAddressCriterion(try Coinbase.DeveloperPlatform.MintAddressCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solData") { return .solDataCriterion(try Coinbase.DeveloperPlatform.SolDataCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("programId") { return .programIdCriterion(try Coinbase.DeveloperPlatform.ProgramIdCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solNetwork") { return .solNetworkCriterion(try Coinbase.DeveloperPlatform.SolNetworkCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmMessage") { return .evmMessageCriterion(try Coinbase.DeveloperPlatform.EvmMessageCriterion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solMessage") { return .solMessageCriterion(try Coinbase.DeveloperPlatform.SolMessageCriterion.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ethValueCriterion(let value): try Coinbase.DeveloperPlatform.EthValueCriterion.coder.json(value)
                case .evmAddressCriterion(let value): try Coinbase.DeveloperPlatform.EvmAddressCriterion.coder.json(value)
                case .evmNetworkCriterion(let value): try Coinbase.DeveloperPlatform.EvmNetworkCriterion.coder.json(value)
                case .evmDataCriterion(let value): try Coinbase.DeveloperPlatform.EvmDataCriterion.coder.json(value)
                case .evmMessageCriterion(let value): try Coinbase.DeveloperPlatform.EvmMessageCriterion.coder.json(value)
                case .signEvmTypedDataFieldCriterion(let value): try Coinbase.DeveloperPlatform.SignEvmTypedDataFieldCriterion.coder.json(value)
                case .signEvmTypedDataVerifyingContractCriterion(let value): try Coinbase.DeveloperPlatform.SignEvmTypedDataVerifyingContractCriterion.coder.json(value)
                case .netUsdChangeCriterion(let value): try Coinbase.DeveloperPlatform.NetUSDChangeCriterion.coder.json(value)
                case .solAddressCriterion(let value): try Coinbase.DeveloperPlatform.SolAddressCriterion.coder.json(value)
                case .solValueCriterion(let value): try Coinbase.DeveloperPlatform.SolValueCriterion.coder.json(value)
                case .splAddressCriterion(let value): try Coinbase.DeveloperPlatform.SplAddressCriterion.coder.json(value)
                case .splValueCriterion(let value): try Coinbase.DeveloperPlatform.SplValueCriterion.coder.json(value)
                case .mintAddressCriterion(let value): try Coinbase.DeveloperPlatform.MintAddressCriterion.coder.json(value)
                case .solDataCriterion(let value): try Coinbase.DeveloperPlatform.SolDataCriterion.coder.json(value)
                case .solMessageCriterion(let value): try Coinbase.DeveloperPlatform.SolMessageCriterion.coder.json(value)
                case .programIdCriterion(let value): try Coinbase.DeveloperPlatform.ProgramIdCriterion.coder.json(value)
                case .solNetworkCriterion(let value): try Coinbase.DeveloperPlatform.SolNetworkCriterion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
