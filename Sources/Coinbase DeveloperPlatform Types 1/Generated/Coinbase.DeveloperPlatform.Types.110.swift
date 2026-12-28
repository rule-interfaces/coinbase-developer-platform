import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402ResourceInfo: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var description: String?
        @Named("mimeType")
        public var mimeType: String?

        public init(url: String? = nil, description: String? = nil, mimeType: String? = nil) {
            self.url = url
            self.description = description
            self.mimeType = mimeType
        }
    }
}
