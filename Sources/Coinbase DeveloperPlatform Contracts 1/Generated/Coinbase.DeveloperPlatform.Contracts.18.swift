public import Coinbase_DeveloperPlatform_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Wallet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Options: Options.Interface, Sendable {
        public protocol Interface {
            func get(mandateId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WalletMandateRevocationOptionsResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Wallet.Options: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Wallet.Options.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/mandates"
        \.mandateId
        "revocations/wallet/options"
    }
}
