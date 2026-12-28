import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ByName: ByName.Interface, Sendable {
        public protocol Interface {
            func export(
                name: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Request.ExportHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Request.Export
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Reply.Export
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Export: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/solana/accounts/export/by-name"
        \.name
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Request.ExportHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Request.Export.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Request {
    public struct ExportHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Export: Hashable, Sendable, JSON.Coded {
        @Named("exportEncryptionKey")
        public var exportEncryptionKey: String

        public init(exportEncryptionKey: String) {
            self.exportEncryptionKey = exportEncryptionKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Export: Hashable, Sendable, JSON.Coded {
        @Named("encryptedPrivateKey")
        public var encryptedPrivateKey: String

        public init(encryptedPrivateKey: String) {
            self.encryptedPrivateKey = encryptedPrivateKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Request.ExportHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName.Request.ExportHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}
