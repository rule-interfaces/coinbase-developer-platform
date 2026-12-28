public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Address: Address.Interface, Sendable {
        public protocol Interface {
            var delegation: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address: HTTP.Interface {}
