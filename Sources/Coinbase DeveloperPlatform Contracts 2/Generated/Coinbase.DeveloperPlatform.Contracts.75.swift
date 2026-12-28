public import Coinbase_DeveloperPlatform_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bundles: Bundles.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402BundlesResponse
            func get(bundleSlug: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402BundleResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Bundles: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Bundles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/x402/discovery/bundles"
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Bundles.GetBundleSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/x402/discovery/bundles"
        \.bundleSlug
    }
}
