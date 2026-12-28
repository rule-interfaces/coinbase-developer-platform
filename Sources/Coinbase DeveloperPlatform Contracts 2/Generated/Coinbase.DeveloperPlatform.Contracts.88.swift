import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upgrade: Upgrade.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Reply.CreateReply>
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/onramp/limits/upgrade"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Reply.CreateReply>>,
            Coinbase.DeveloperPlatform.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Reply.CreateReply.coder), or: Coinbase.DeveloperPlatform.Failure.refusal)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String
        @Named("userIdType")
        public let userIdType: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create.UserIdType
        @Named("interactionMode")
        public var interactionMode: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create.InteractionMode?
        public var fields: Coinbase.DeveloperPlatform.OnrampLimitUpgradeIdentityFields?

        public init(
            userId: String,
            interactionMode: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create.InteractionMode? = nil,
            fields: Coinbase.DeveloperPlatform.OnrampLimitUpgradeIdentityFields? = nil
        ) {
            self.userId = userId
            self.interactionMode = interactionMode
            self.fields = fields
            self.userIdType = .phoneNumber
        }

        private init(
            userId: String,
            userIdType: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create.UserIdType,
            interactionMode: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create.InteractionMode?,
            fields: Coinbase.DeveloperPlatform.OnrampLimitUpgradeIdentityFields?
        ) {
            self.userId = userId
            self.userIdType = userIdType
            self.interactionMode = interactionMode
            self.fields = fields
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Reply {
    public enum CreateReply: Hashable, Sendable {
        case ok(Coinbase.DeveloperPlatform.OnrampLimitUpgradeEmbeddedResponse)
        case accepted
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create.UserIdType {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create.InteractionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "embedded": .embedded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .embedded: "embedded"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create {
    public enum UserIdType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phoneNumber = "phone_number"
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Request.Create {
    public enum InteractionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case embedded
        case other(String)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Reply.CreateReply {
    static var coder: HTTP.Reply.Cases<CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Reply.CreateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Coinbase.DeveloperPlatform.OnrampLimitUpgradeEmbeddedResponse.coder).parse(&reply))
                case 202: .accepted
                default: throw .malformed
                }
            },
            writing: { (value: CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade.Reply.CreateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Coinbase.DeveloperPlatform.OnrampLimitUpgradeEmbeddedResponse.coder).serialize(value, into: &reply)
                case (.accepted, 202): break
                default: throw .unprintable
                }
            }
        )
    }
}
