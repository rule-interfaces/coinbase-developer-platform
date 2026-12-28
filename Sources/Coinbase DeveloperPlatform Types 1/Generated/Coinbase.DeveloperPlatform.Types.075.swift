import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferExchangeRate: Hashable, Sendable, JSON.Coded {
        @Named("sourceAsset")
        public var sourceAsset: String
        @Named("targetAsset")
        public var targetAsset: String
        public var rate: String

        public init(sourceAsset: String, targetAsset: String, rate: String) {
            self.sourceAsset = sourceAsset
            self.targetAsset = targetAsset
            self.rate = rate
        }
    }
}
