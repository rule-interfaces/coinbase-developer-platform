public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            var transaction: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send: HTTP.Interface {}
