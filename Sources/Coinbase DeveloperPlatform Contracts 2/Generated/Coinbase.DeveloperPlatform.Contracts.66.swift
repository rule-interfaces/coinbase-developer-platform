public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CoinbaseDeveloperPlatformContracts2.Data {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var subscriptions: CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions { get }
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks: HTTP.Interface {}
