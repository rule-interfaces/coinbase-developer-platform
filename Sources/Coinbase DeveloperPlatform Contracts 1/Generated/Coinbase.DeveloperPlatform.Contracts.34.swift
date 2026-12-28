public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evm: Evm.Interface, Sendable {
        public protocol Interface {
            var borrowProducts: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm: HTTP.Interface {}
