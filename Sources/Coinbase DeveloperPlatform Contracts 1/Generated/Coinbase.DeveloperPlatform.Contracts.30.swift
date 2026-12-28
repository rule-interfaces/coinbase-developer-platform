public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Email
import Email_Form
import Email_JSON
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts1.EndUsers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lookup: Lookup.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Request.GetQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Reply.Get
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/end-users/lookup"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Request.GetQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        @Named("oauthProvider")
        public var oauthProvider: CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Request.GetQuery.OauthProvider?
        @Named("oauthSubject")
        public var oauthSubject: String?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("siweAddress")
        public var siweAddress: String?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            oauthProvider: CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Request.GetQuery.OauthProvider? = nil,
            oauthSubject: String? = nil,
            phoneNumber: String? = nil,
            siweAddress: String? = nil
        ) {
            self.email = email
            self.oauthProvider = oauthProvider
            self.oauthSubject = oauthSubject
            self.phoneNumber = phoneNumber
            self.siweAddress = siweAddress
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("endUsers")
        public var endUsers: [Coinbase.DeveloperPlatform.EndUser]

        public init(endUsers: [Coinbase.DeveloperPlatform.EndUser]) {
            self.endUsers = endUsers
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Request.GetQuery.OauthProvider {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Request.GetQuery {
    public enum OauthProvider: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case google
        case apple
        case x
        case telegram
        case github
    }
}
