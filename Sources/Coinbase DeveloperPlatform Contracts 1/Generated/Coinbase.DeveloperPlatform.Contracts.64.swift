public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sign: Sign.Interface, Sendable {
        public protocol Interface {
            var message: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.Message { get }
            var transaction: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.Transaction { get }
            var x402Payment: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign: HTTP.Interface {}
