public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Onramp: Onramp.Interface, Sendable {
        public protocol Interface {
            var verifications: CoinbaseDeveloperPlatformContracts2.Onramp.Verifications { get }
            var orders: CoinbaseDeveloperPlatformContracts2.Onramp.Orders { get }
            var sessions: CoinbaseDeveloperPlatformContracts2.Onramp.Sessions { get }
            var mobile: CoinbaseDeveloperPlatformContracts2.Onramp.Mobile { get }
            var limits: CoinbaseDeveloperPlatformContracts2.Onramp.Limits { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp: HTTP.Interface {}
