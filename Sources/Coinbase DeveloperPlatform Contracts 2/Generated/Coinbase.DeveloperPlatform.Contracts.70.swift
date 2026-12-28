public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.X402 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Supported: Supported.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.X402.Supported.Reply.Get
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Supported: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.X402.Supported.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/x402/supported"
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Supported {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.X402.Supported.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var kinds: [Coinbase.DeveloperPlatform.X402SupportedPaymentKind]
        public var extensions: [String]
        public var signers: [String: [String]]

        public init(kinds: [Coinbase.DeveloperPlatform.X402SupportedPaymentKind], extensions: [String], signers: [String: [String]]) {
            self.kinds = kinds
            self.extensions = extensions
            self.signers = signers
        }
    }
}
