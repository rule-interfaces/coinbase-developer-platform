public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Registrations: Registrations.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation.Registrations.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.IosAttestationRegistrationResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation.Registrations: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation.Registrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/onramp/mobile/attestation/registrations"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation.Registrations.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation.Registrations {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation.Registrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var challenge: String
        public var ios: Coinbase.DeveloperPlatform.IosAttestationPayload

        public init(challenge: String, ios: Coinbase.DeveloperPlatform.IosAttestationPayload) {
            self.challenge = challenge
            self.ios = ios
        }
    }
}
