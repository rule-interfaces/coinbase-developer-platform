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
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Resources.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402DiscoveryResourcesResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Resources: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Resources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/x402/discovery/resources"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.X402.Discovery.Resources.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Resources {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Resources.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var type: String?
        public var limit: Int64?
        public var offset: Int64?

        public init(type: String? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.type = type
            self.limit = limit
            self.offset = offset
        }
    }
}
