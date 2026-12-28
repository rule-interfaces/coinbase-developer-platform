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

extension CoinbaseDeveloperPlatformContracts2.Data.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CoinbaseDeveloperPlatformContracts2.Data.Query.Schema.Request.GetQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.OnchainDataSchemaResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Query.Schema: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Data.Query.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/data/query/schema"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.Data.Query.Schema.Request.GetQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Query.Schema {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Data.Query.Schema.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var database: CoinbaseDeveloperPlatformContracts2.Data.Query.Schema.Request.GetQuery.Database?
        public var table: String?

        public init(database: CoinbaseDeveloperPlatformContracts2.Data.Query.Schema.Request.GetQuery.Database? = nil, table: String? = nil) {
            self.database = database
            self.table = table
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Query.Schema.Request.GetQuery.Database {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Query.Schema.Request.GetQuery {
    public enum Database: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case base
        case baseSepolia = "base_sepolia"
        case solana
        case hyperevm
    }
}
