public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lend: Lend.Interface, Sendable {
        public protocol Interface {
            var redeemFees: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.RedeemFees { get }
            var deposit: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Deposit { get }
            var withdraw: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Withdraw { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend: HTTP.Interface {}
