public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ByName: ByName.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SolanaAccount
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.ByName: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.ByName.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/solana/accounts/by-name"
        \.name
    }
}
