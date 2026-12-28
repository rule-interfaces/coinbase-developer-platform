public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evm: Evm.Interface, Sendable {
        public protocol Interface {
            var sign: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign { get }
            var send: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Send { get }
            var lend: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend { get }
            var eip7702: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702 { get }
            var smartAccounts: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm: HTTP.Interface {}
