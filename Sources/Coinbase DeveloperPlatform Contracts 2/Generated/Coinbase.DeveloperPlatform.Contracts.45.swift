public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            var byName: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export: HTTP.Interface {}
