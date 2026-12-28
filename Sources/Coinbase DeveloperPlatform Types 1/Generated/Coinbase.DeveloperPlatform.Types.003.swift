public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balance: Hashable, Sendable, JSON.Coded {
        public var asset: Coinbase.DeveloperPlatform.BalancesAsset
        public var amount: [String: Coinbase.DeveloperPlatform.AmountDetail]

        public init(asset: Coinbase.DeveloperPlatform.BalancesAsset, amount: [String: Coinbase.DeveloperPlatform.AmountDetail]) {
            self.asset = asset
            self.amount = amount
        }
    }
}
