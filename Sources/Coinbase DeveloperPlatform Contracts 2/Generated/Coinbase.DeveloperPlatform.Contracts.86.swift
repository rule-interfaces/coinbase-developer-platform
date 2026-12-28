public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attestation: Attestation.Interface, Sendable {
        public protocol Interface {
            var challenges: CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation.Challenges { get }
            var registrations: CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation.Registrations { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation: HTTP.Interface {}
