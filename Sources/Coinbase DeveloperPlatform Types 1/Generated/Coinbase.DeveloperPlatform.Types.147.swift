public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402Bundle: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var name: String
        public var description: String?

        public init(slug: String, name: String, description: String? = nil) {
            self.slug = slug
            self.name = name
            self.description = description
        }
    }
}
