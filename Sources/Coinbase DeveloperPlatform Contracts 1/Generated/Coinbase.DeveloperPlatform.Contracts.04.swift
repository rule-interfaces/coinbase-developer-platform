import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension CoinbaseDeveloperPlatformContracts1.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Requirements: Requirements.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request.GetQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> [String: Coinbase.DeveloperPlatform.Requirement]
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Requirements: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/customers/requirements"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request.GetQuery.self).minimum(1, "capabilities") { $0.capabilities.count }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Requirements {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("customerType")
        public let customerType: CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request.GetQuery.CustomerType
        public var capabilities: [CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request.GetQuery.Capabilities]
        @Named("countryCode")
        public var countryCode: String?
        public var citizenship: String?

        public init(capabilities: [CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request.GetQuery.Capabilities], countryCode: String? = nil, citizenship: String? = nil) {
            self.capabilities = capabilities
            self.countryCode = countryCode
            self.citizenship = citizenship
            self.customerType = .individual
        }

        private init(
            customerType: CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request.GetQuery.CustomerType,
            capabilities: [CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request.GetQuery.Capabilities],
            countryCode: String?,
            citizenship: String?
        ) {
            self.customerType = customerType
            self.capabilities = capabilities
            self.countryCode = countryCode
            self.citizenship = citizenship
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request.GetQuery.CustomerType {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request.GetQuery.Capabilities {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request.GetQuery {
    public enum CustomerType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case individual
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Request.GetQuery {
    public enum Capabilities: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case custodyCrypto
        case custodyFiat
        case custodyStablecoin
        case tradeCrypto
        case tradeStablecoin
        case transferCrypto
        case transferFiat
        case transferStablecoin
    }
}
