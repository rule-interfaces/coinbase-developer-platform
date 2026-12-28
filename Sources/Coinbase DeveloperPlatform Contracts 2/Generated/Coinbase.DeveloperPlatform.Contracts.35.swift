public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evm: Evm.Interface, Sendable {
        public protocol Interface {
            var accounts: CoinbaseDeveloperPlatformContracts2.Evm.Accounts { get }
            var eip7702: CoinbaseDeveloperPlatformContracts2.Evm.Eip7702 { get }
            var smartAccounts: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts { get }
            var swaps: CoinbaseDeveloperPlatformContracts2.Evm.Swaps { get }
            var tokenBalances: CoinbaseDeveloperPlatformContracts2.Evm.TokenBalances { get }
            var faucet: CoinbaseDeveloperPlatformContracts2.Evm.Faucet { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm: HTTP.Interface {}
