public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402BundleResponse: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var name: String
        public var resources: [Coinbase.DeveloperPlatform.X402DiscoveryResource]
        public var description: String?

        public init(slug: String, name: String, resources: [Coinbase.DeveloperPlatform.X402DiscoveryResource], description: String? = nil) {
            self.slug = slug
            self.name = name
            self.resources = resources
            self.description = description
        }
    }
}
