public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402DiscoveryResource: Hashable, Sendable, JSON.Coded {
        public var resource: String
        public var type: Coinbase.DeveloperPlatform.X402DiscoveryResource.TypeValue
        @Named("x402Version")
        public var x402Version: Int64
        public var description: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var accepts: [Coinbase.DeveloperPlatform.X402PaymentRequirements]?
        public var extensions: JSON?
        public var quality: Coinbase.DeveloperPlatform.X402ResourceQuality?
        @Named("serviceName")
        public var serviceName: String?
        public var tags: [String]?
        @Named("bundleSlugs")
        public var bundleSlugs: [String]?
        @Named("iconUrl")
        public var iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var curated: Bool?
        @Named("skillUrl")
        public var skillUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            resource: String,
            type: Coinbase.DeveloperPlatform.X402DiscoveryResource.TypeValue,
            x402Version: Int64,
            description: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            accepts: [Coinbase.DeveloperPlatform.X402PaymentRequirements]? = nil,
            extensions: JSON? = nil,
            quality: Coinbase.DeveloperPlatform.X402ResourceQuality? = nil,
            serviceName: String? = nil,
            tags: [String]? = nil,
            bundleSlugs: [String]? = nil,
            iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            curated: Bool? = nil,
            skillUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.resource = resource
            self.type = type
            self.x402Version = x402Version
            self.description = description
            self.lastUpdated = lastUpdated
            self.accepts = accepts
            self.extensions = extensions
            self.quality = quality
            self.serviceName = serviceName
            self.tags = tags
            self.bundleSlugs = bundleSlugs
            self.iconUrl = iconUrl
            self.curated = curated
            self.skillUrl = skillUrl
        }
    }
}

extension Coinbase.DeveloperPlatform.X402DiscoveryResource.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "mcp": .mcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .mcp: "mcp"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.X402DiscoveryResource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case mcp
        case other(String)
    }
}
