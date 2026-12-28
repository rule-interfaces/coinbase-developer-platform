public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts1.EndUsers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var validateToken: CoinbaseDeveloperPlatformContracts1.EndUsers.Auth.ValidateToken { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Auth: HTTP.Interface {}
