public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum GetSwapPriceResponseWrapper: Hashable, Sendable, JSON.Coded {
        indirect case getSwapPriceResponse(Coinbase.DeveloperPlatform.GetSwapPriceResponse)
        indirect case swapUnavailableResponse(Coinbase.DeveloperPlatform.SwapUnavailableResponse)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.GetSwapPriceResponseWrapper {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && Coinbase.DeveloperPlatform.has(json, ["blockNumber", "toAmount", "toToken", "fees", "issues", "liquidityAvailable", "minToAmount", "fromAmount", "fromToken", "gasPrice"])
                {
                    return .getSwapPriceResponse(try Coinbase.DeveloperPlatform.GetSwapPriceResponse.coder.parse(json: json))
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["liquidityAvailable"]) {
                    return .swapUnavailableResponse(try Coinbase.DeveloperPlatform.SwapUnavailableResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getSwapPriceResponse(let value): try Coinbase.DeveloperPlatform.GetSwapPriceResponse.coder.json(value)
                case .swapUnavailableResponse(let value): try Coinbase.DeveloperPlatform.SwapUnavailableResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
