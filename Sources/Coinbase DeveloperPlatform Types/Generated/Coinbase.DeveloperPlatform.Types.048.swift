public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402BundlesResponse: Hashable, Sendable, JSON.Coded {
        public var bundles: [Coinbase.DeveloperPlatform.X402Bundle]

        public init(bundles: [Coinbase.DeveloperPlatform.X402Bundle]) {
            self.bundles = bundles
        }
    }
}
