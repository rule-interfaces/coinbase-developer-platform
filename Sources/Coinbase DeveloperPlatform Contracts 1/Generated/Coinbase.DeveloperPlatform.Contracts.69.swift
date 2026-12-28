public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmbeddedWalletApi: EmbeddedWalletApi.Interface, Sendable {
        public protocol Interface {
            var evm: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm { get }
            var endUsers: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi: HTTP.Interface {}
