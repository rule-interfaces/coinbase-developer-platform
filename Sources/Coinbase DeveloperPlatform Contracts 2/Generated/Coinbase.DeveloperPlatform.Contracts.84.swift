public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Challenges: Challenges.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.IosAttestationChallenge
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation.Challenges: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation.Challenges.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/onramp/mobile/attestation/challenges"
    }
}
