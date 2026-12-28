import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402DiscoveryResourcesResponse: Hashable, Sendable, JSON.Coded {
        @Named("x402Version")
        public var x402Version: Int64
        public var items: [Coinbase.DeveloperPlatform.X402DiscoveryResource]
        public var pagination: Coinbase.DeveloperPlatform.X402DiscoveryResourcesResponse.Pagination

        public init(x402Version: Int64, items: [Coinbase.DeveloperPlatform.X402DiscoveryResource], pagination: Coinbase.DeveloperPlatform.X402DiscoveryResourcesResponse.Pagination) {
            self.x402Version = x402Version
            self.items = items
            self.pagination = pagination
        }
    }
}

extension Coinbase.DeveloperPlatform.X402DiscoveryResourcesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var total: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil, total: Int64? = nil) {
            self.limit = limit
            self.offset = offset
            self.total = total
        }
    }
}
