public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct X402: X402.Interface, Sendable {
        public protocol Interface {
            var verify: CoinbaseDeveloperPlatformContracts2.X402.Verify { get }
            var settle: CoinbaseDeveloperPlatformContracts2.X402.Settle { get }
            var supported: CoinbaseDeveloperPlatformContracts2.X402.Supported { get }
            var discovery: CoinbaseDeveloperPlatformContracts2.X402.Discovery { get }
            var validate: CoinbaseDeveloperPlatformContracts2.X402.Validate { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402: HTTP.Interface {}
