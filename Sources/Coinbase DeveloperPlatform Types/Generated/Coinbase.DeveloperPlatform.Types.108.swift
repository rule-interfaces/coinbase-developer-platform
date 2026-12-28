public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum PolicyCriterionObservation: Hashable, Sendable, JSON.Coded {
        indirect case ethValueObservation(Coinbase.DeveloperPlatform.EthValueObservation)
        indirect case evmAddressObservation(Coinbase.DeveloperPlatform.EvmAddressObservation)
        indirect case evmNetworkObservation(Coinbase.DeveloperPlatform.EvmNetworkObservation)
        indirect case evmDataObservation(Coinbase.DeveloperPlatform.EvmDataObservation)
        indirect case evmMessageObservation(Coinbase.DeveloperPlatform.EvmMessageObservation)
        indirect case evmTypedDataFieldObservation(Coinbase.DeveloperPlatform.EvmTypedDataFieldObservation)
        indirect case evmTypedDataVerifyingContractObservation(Coinbase.DeveloperPlatform.EvmTypedDataVerifyingContractObservation)
        indirect case netUsdChangeObservation(Coinbase.DeveloperPlatform.NetUSDChangeObservation)
        indirect case solAddressObservation(Coinbase.DeveloperPlatform.SolAddressObservation)
        indirect case solValueObservation(Coinbase.DeveloperPlatform.SolValueObservation)
        indirect case splAddressObservation(Coinbase.DeveloperPlatform.SplAddressObservation)
        indirect case splValueObservation(Coinbase.DeveloperPlatform.SplValueObservation)
        indirect case mintAddressObservation(Coinbase.DeveloperPlatform.MintAddressObservation)
        indirect case solDataObservation(Coinbase.DeveloperPlatform.SolDataObservation)
        indirect case solMessageObservation(Coinbase.DeveloperPlatform.SolMessageObservation)
        indirect case programIdObservation(Coinbase.DeveloperPlatform.ProgramIdObservation)
        indirect case solNetworkObservation(Coinbase.DeveloperPlatform.SolNetworkObservation)
        indirect case rateLimitingObservation(Coinbase.DeveloperPlatform.RateLimitingObservation)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.PolicyCriterionObservation {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("evmMessage") { return .evmMessageObservation(try Coinbase.DeveloperPlatform.EvmMessageObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solMessage") { return .solMessageObservation(try Coinbase.DeveloperPlatform.SolMessageObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmTypedDataField") {
                    return .evmTypedDataFieldObservation(try Coinbase.DeveloperPlatform.EvmTypedDataFieldObservation.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("solData") { return .solDataObservation(try Coinbase.DeveloperPlatform.SolDataObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("rateLimiting") { return .rateLimitingObservation(try Coinbase.DeveloperPlatform.RateLimitingObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ethValue") { return .ethValueObservation(try Coinbase.DeveloperPlatform.EthValueObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmData") { return .evmDataObservation(try Coinbase.DeveloperPlatform.EvmDataObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("netUSDChange") { return .netUsdChangeObservation(try Coinbase.DeveloperPlatform.NetUSDChangeObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solAddress") { return .solAddressObservation(try Coinbase.DeveloperPlatform.SolAddressObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("solValue") { return .solValueObservation(try Coinbase.DeveloperPlatform.SolValueObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splAddress") { return .splAddressObservation(try Coinbase.DeveloperPlatform.SplAddressObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splValue") { return .splValueObservation(try Coinbase.DeveloperPlatform.SplValueObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mintAddress") { return .mintAddressObservation(try Coinbase.DeveloperPlatform.MintAddressObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("programId") { return .programIdObservation(try Coinbase.DeveloperPlatform.ProgramIdObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmAddress") { return .evmAddressObservation(try Coinbase.DeveloperPlatform.EvmAddressObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmNetwork") { return .evmNetworkObservation(try Coinbase.DeveloperPlatform.EvmNetworkObservation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("evmTypedDataVerifyingContract") {
                    return .evmTypedDataVerifyingContractObservation(try Coinbase.DeveloperPlatform.EvmTypedDataVerifyingContractObservation.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("solNetwork") { return .solNetworkObservation(try Coinbase.DeveloperPlatform.SolNetworkObservation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ethValueObservation(let value): try Coinbase.DeveloperPlatform.EthValueObservation.coder.json(value)
                case .evmAddressObservation(let value): try Coinbase.DeveloperPlatform.EvmAddressObservation.coder.json(value)
                case .evmNetworkObservation(let value): try Coinbase.DeveloperPlatform.EvmNetworkObservation.coder.json(value)
                case .evmDataObservation(let value): try Coinbase.DeveloperPlatform.EvmDataObservation.coder.json(value)
                case .evmMessageObservation(let value): try Coinbase.DeveloperPlatform.EvmMessageObservation.coder.json(value)
                case .evmTypedDataFieldObservation(let value): try Coinbase.DeveloperPlatform.EvmTypedDataFieldObservation.coder.json(value)
                case .evmTypedDataVerifyingContractObservation(let value): try Coinbase.DeveloperPlatform.EvmTypedDataVerifyingContractObservation.coder.json(value)
                case .netUsdChangeObservation(let value): try Coinbase.DeveloperPlatform.NetUSDChangeObservation.coder.json(value)
                case .solAddressObservation(let value): try Coinbase.DeveloperPlatform.SolAddressObservation.coder.json(value)
                case .solValueObservation(let value): try Coinbase.DeveloperPlatform.SolValueObservation.coder.json(value)
                case .splAddressObservation(let value): try Coinbase.DeveloperPlatform.SplAddressObservation.coder.json(value)
                case .splValueObservation(let value): try Coinbase.DeveloperPlatform.SplValueObservation.coder.json(value)
                case .mintAddressObservation(let value): try Coinbase.DeveloperPlatform.MintAddressObservation.coder.json(value)
                case .solDataObservation(let value): try Coinbase.DeveloperPlatform.SolDataObservation.coder.json(value)
                case .solMessageObservation(let value): try Coinbase.DeveloperPlatform.SolMessageObservation.coder.json(value)
                case .programIdObservation(let value): try Coinbase.DeveloperPlatform.ProgramIdObservation.coder.json(value)
                case .solNetworkObservation(let value): try Coinbase.DeveloperPlatform.SolNetworkObservation.coder.json(value)
                case .rateLimitingObservation(let value): try Coinbase.DeveloperPlatform.RateLimitingObservation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
