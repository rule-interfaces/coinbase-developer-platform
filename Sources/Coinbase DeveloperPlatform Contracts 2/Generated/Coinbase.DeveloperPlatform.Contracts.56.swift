public import Coinbase_DeveloperPlatform_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension CoinbaseDeveloperPlatformContracts2.Data.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grammar: Grammar.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Coinbase.DeveloperPlatform.Failure) -> String
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Query.Grammar: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Data.Query.Grammar.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/data/query/grammar"
    }
}
