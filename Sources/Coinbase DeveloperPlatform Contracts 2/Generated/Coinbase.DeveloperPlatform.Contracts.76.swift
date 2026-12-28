public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2.X402 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discovery: Discovery.Interface, Sendable {
        public protocol Interface {
            var resources: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Resources { get }
            var merchant: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Merchant { get }
            var search: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Search { get }
            var mcp: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp { get }
            var bundles: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Bundles { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery: HTTP.Interface {}
