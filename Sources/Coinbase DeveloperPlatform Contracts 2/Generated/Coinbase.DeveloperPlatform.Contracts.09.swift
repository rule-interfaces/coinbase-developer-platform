public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eip7702: Eip7702.Interface, Sendable {
        public protocol Interface {
            var delegation: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702: HTTP.Interface {}
