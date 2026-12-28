public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eip7702: Eip7702.Interface, Sendable {
        public protocol Interface {
            var delegation: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702: HTTP.Interface {}
