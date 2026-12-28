import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402SearchResourcesResponse: Hashable, Sendable, JSON.Coded {
        public var resources: [Coinbase.DeveloperPlatform.X402DiscoveryResource]
        @Named("partialResults")
        public var partialResults: Bool
        @Named("x402Version")
        public var x402Version: Int64
        @Named("searchMethod")
        public var searchMethod: Coinbase.DeveloperPlatform.X402SearchResourcesResponse.SearchMethod?

        public init(
            resources: [Coinbase.DeveloperPlatform.X402DiscoveryResource],
            partialResults: Bool,
            x402Version: Int64,
            searchMethod: Coinbase.DeveloperPlatform.X402SearchResourcesResponse.SearchMethod? = nil
        ) {
            self.resources = resources
            self.partialResults = partialResults
            self.x402Version = x402Version
            self.searchMethod = searchMethod
        }
    }
}

extension Coinbase.DeveloperPlatform.X402SearchResourcesResponse.SearchMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "vector": .vector
            case "hybrid": .hybrid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .vector: "vector"
        case .hybrid: "hybrid"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.X402SearchResourcesResponse {
    public enum SearchMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case vector
        case hybrid
        case other(String)
    }
}
