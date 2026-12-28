public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension CoinbaseDeveloperPlatformContracts2.Data.Evm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TokenOwnership: TokenOwnership.Interface, Sendable {
        public protocol Interface {
            func list(network: String, address: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.AccountTokenAddressesResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Evm.TokenOwnership: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Data.Evm.TokenOwnership.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/data/evm/token-ownership"
        \.network
        \.address
    }
}
