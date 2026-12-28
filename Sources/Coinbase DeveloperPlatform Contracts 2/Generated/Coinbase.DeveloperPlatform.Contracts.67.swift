public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Data: Data.Interface, Sendable {
        public protocol Interface {
            var query: CoinbaseDeveloperPlatformContracts2.Data.Query { get }
            var evm: CoinbaseDeveloperPlatformContracts2.Data.Evm { get }
            var webhooks: CoinbaseDeveloperPlatformContracts2.Data.Webhooks { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data: HTTP.Interface {}
