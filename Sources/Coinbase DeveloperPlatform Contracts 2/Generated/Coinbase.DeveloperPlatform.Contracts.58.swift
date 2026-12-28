public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2.Data {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var run: CoinbaseDeveloperPlatformContracts2.Data.Query.Run { get }
            var grammar: CoinbaseDeveloperPlatformContracts2.Data.Query.Grammar { get }
            var schema: CoinbaseDeveloperPlatformContracts2.Data.Query.Schema { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Query: HTTP.Interface {}
