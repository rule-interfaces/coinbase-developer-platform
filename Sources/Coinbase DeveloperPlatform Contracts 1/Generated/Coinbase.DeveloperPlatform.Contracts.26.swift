public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Acceptance: Acceptance.Interface, Sendable {
        public protocol Interface {
            var topUpLinks: CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Acceptance: HTTP.Interface {}
