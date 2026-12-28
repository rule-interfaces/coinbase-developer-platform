import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Data.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Run: Run.Interface, Sendable {
        public protocol Interface {
            func create(_ request: CoinbaseDeveloperPlatformContracts2.Data.Query.Run.Request.Create) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.OnchainDataResult
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Query.Run: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Data.Query.Run.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/data/query/run"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Data.Query.Run.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Query.Run {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Data.Query.Run.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sql: String
        public var cache: CoinbaseDeveloperPlatformContracts2.Data.Query.Run.Request.Create.Cache?

        public init(sql: String, cache: CoinbaseDeveloperPlatformContracts2.Data.Query.Run.Request.Create.Cache? = nil) {
            self.sql = sql
            self.cache = cache
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Query.Run.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cache: Hashable, Sendable, JSON.Coded {
        @Named("maxAgeMs")
        public var maxAgeMs: Int64?

        public init(maxAgeMs: Int64? = nil) {
            self.maxAgeMs = maxAgeMs
        }
    }
}
