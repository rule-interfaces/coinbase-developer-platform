public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2.Onramp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mobile: Mobile.Interface, Sendable {
        public protocol Interface {
            var sessions: CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions { get }
            var attestation: CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile: HTTP.Interface {}
