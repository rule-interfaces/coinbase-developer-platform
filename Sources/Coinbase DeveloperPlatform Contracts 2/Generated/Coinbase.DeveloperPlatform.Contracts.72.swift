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
    public struct Merchant: Merchant.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Merchant.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402DiscoveryMerchantResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Merchant: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Merchant.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/x402/discovery/merchant"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.X402.Discovery.Merchant.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Merchant {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Merchant.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("payTo")
        public var payTo: String
        public var limit: Int64?
        public var offset: Int64?

        public init(payTo: String, limit: Int64? = nil, offset: Int64? = nil) {
            self.payTo = payTo
            self.limit = limit
            self.offset = offset
        }
    }
}
