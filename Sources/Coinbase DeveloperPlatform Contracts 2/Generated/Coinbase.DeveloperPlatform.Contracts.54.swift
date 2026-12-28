public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Solana: Solana.Interface, Sendable {
        public protocol Interface {
            var accounts: CoinbaseDeveloperPlatformContracts2.Solana.Accounts { get }
            var faucet: CoinbaseDeveloperPlatformContracts2.Solana.Faucet { get }
            var tokenBalances: CoinbaseDeveloperPlatformContracts2.Solana.TokenBalances { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana: HTTP.Interface {}
