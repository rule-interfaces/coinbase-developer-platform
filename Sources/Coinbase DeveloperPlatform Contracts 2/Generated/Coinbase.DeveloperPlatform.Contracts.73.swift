import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Search.Request.GetQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402SearchResourcesResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Search: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/x402/discovery/search"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.X402.Discovery.Search.Request.GetQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Search {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Search.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var query: String?
        public var network: String?
        public var asset: String?
        public var scheme: String?
        @Named("payTo")
        public var payTo: String?
        @Named("urlSubstring")
        public var urlSubstring: String?
        @Named("maxUsdPrice")
        public var maxUsdPrice: String?
        public var extensions: [String]?
        public var tags: [String]?
        @Named("bundleSlugs")
        public var bundleSlugs: [String]?
        @Named("curatedOnly")
        public var curatedOnly: Bool?
        public var limit: Int64?

        public init(
            query: String? = nil,
            network: String? = nil,
            asset: String? = nil,
            scheme: String? = nil,
            payTo: String? = nil,
            urlSubstring: String? = nil,
            maxUsdPrice: String? = nil,
            extensions: [String]? = nil,
            tags: [String]? = nil,
            bundleSlugs: [String]? = nil,
            curatedOnly: Bool? = nil,
            limit: Int64? = nil
        ) {
            self.query = query
            self.network = network
            self.asset = asset
            self.scheme = scheme
            self.payTo = payTo
            self.urlSubstring = urlSubstring
            self.maxUsdPrice = maxUsdPrice
            self.extensions = extensions
            self.tags = tags
            self.bundleSlugs = bundleSlugs
            self.curatedOnly = curatedOnly
            self.limit = limit
        }
    }
}
