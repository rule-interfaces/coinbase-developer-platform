public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EndUsers: EndUsers.Interface, Sendable {
        public protocol Interface {
            var evm: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm { get }
            var delegation: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation { get }
            var address: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address { get }
            var solana: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers: HTTP.Interface {}
