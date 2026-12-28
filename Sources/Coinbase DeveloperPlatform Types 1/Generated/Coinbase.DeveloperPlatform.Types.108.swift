import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BorrowProductAsset: Hashable, Sendable, JSON.Coded {
        @Named("assetId")
        public var assetId: String
        public var token: Coinbase.DeveloperPlatform.BorrowProductToken
        public var capabilities: [Coinbase.DeveloperPlatform.BorrowProductAssetCapability]

        public init(assetId: String, token: Coinbase.DeveloperPlatform.BorrowProductToken, capabilities: [Coinbase.DeveloperPlatform.BorrowProductAssetCapability]) {
            self.assetId = assetId
            self.token = token
            self.capabilities = capabilities
        }
    }
}
