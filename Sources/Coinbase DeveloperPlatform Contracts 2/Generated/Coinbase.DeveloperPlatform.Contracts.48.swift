public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sign: Sign.Interface, Sendable {
        public protocol Interface {
            var transaction: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Transaction { get }
            var message: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign: HTTP.Interface {}
