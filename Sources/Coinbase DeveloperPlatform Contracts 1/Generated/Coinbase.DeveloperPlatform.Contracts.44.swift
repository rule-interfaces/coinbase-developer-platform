public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lend: Lend.Interface, Sendable {
        public protocol Interface {
            var positions: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Positions { get }
            var deposit: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Deposit { get }
            var withdraw: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Withdraw { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend: HTTP.Interface {}
