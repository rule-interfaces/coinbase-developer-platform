public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var challenges: CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges { get }
            func create(
                _ request: CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Reply.Create
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/onramp/mobile/sessions"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var challenge: String
        public var ios: Coinbase.DeveloperPlatform.IosAssertionPayload?
        public var android: Coinbase.DeveloperPlatform.AndroidIntegrityPayload?

        public init(challenge: String, ios: Coinbase.DeveloperPlatform.IosAssertionPayload? = nil, android: Coinbase.DeveloperPlatform.AndroidIntegrityPayload? = nil) {
            self.challenge = challenge
            self.ios = ios
            self.android = android
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var session: Coinbase.DeveloperPlatform.OnrampSession

        public init(session: Coinbase.DeveloperPlatform.OnrampSession) {
            self.session = session
        }
    }
}
