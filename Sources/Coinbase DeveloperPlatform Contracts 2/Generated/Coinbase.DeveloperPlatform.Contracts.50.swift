public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            var transaction: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send: HTTP.Interface {}
