import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ValidateToken: ValidateToken.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: CoinbaseDeveloperPlatformContracts1.EndUsers.Auth.ValidateToken.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EndUser
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Auth.ValidateToken: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Auth.ValidateToken.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/end-users/auth/validate-token"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.EndUsers.Auth.ValidateToken.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Auth.ValidateToken {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Auth.ValidateToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accessToken")
        public var accessToken: String

        public init(accessToken: String) {
            self.accessToken = accessToken
        }
    }
}
