public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2.Data {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evm: Evm.Interface, Sendable {
        public protocol Interface {
            var tokenOwnership: CoinbaseDeveloperPlatformContracts2.Data.Evm.TokenOwnership { get }
            var tokenBalances: CoinbaseDeveloperPlatformContracts2.Data.Evm.TokenBalances { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Evm: HTTP.Interface {}
