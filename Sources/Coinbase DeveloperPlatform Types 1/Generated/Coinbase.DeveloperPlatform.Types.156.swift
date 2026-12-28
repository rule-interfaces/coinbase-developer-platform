public import JSON

extension Coinbase.DeveloperPlatform {
    public enum DepositDestinationTarget: Hashable, Sendable, JSON.Coded {
        indirect case depositDestinationTargetAccount(Coinbase.DeveloperPlatform.DepositDestinationTargetAccount)
        indirect case depositDestinationTargetOnchainAddress(Coinbase.DeveloperPlatform.DepositDestinationTargetOnchainAddress)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.DepositDestinationTarget {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["address", "network", "asset"]) {
                    return .depositDestinationTargetOnchainAddress(try Coinbase.DeveloperPlatform.DepositDestinationTargetOnchainAddress.coder.parse(json: json))
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["asset"]) {
                    return .depositDestinationTargetAccount(try Coinbase.DeveloperPlatform.DepositDestinationTargetAccount.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .depositDestinationTargetAccount(let value): try Coinbase.DeveloperPlatform.DepositDestinationTargetAccount.coder.json(value)
                case .depositDestinationTargetOnchainAddress(let value): try Coinbase.DeveloperPlatform.DepositDestinationTargetOnchainAddress.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
