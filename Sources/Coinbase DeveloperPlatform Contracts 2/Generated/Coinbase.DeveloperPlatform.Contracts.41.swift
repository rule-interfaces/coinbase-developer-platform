public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PolicyEngine: PolicyEngine.Interface, Sendable {
        public protocol Interface {
            var policies: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies { get }
            var simulate: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Simulate { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine: HTTP.Interface {}
