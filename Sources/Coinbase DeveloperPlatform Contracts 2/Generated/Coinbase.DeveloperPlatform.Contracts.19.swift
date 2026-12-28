public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2.Evm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eip7702: Eip7702.Interface, Sendable {
        public protocol Interface {
            var delegationOperations: CoinbaseDeveloperPlatformContracts2.Evm.Eip7702.DelegationOperations { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Eip7702: HTTP.Interface {}
