import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelegramAuthentication: Hashable, Sendable, JSON.Coded {
        public var type: Coinbase.DeveloperPlatform.TelegramAuthentication.TypeValue
        public var id: Int64
        @Named("authDate")
        public var authDate: Int64
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        @Named("photoUrl")
        public var photoUrl: String?
        public var username: String?

        public init(
            type: Coinbase.DeveloperPlatform.TelegramAuthentication.TypeValue,
            id: Int64,
            authDate: Int64,
            firstName: String? = nil,
            lastName: String? = nil,
            photoUrl: String? = nil,
            username: String? = nil
        ) {
            self.type = type
            self.id = id
            self.authDate = authDate
            self.firstName = firstName
            self.lastName = lastName
            self.photoUrl = photoUrl
            self.username = username
        }
    }
}

extension Coinbase.DeveloperPlatform.TelegramAuthentication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "google": .google
            case "apple": .apple
            case "x": .x
            case "telegram": .telegram
            case "github": .github
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .google: "google"
        case .apple: "apple"
        case .x: "x"
        case .telegram: "telegram"
        case .github: "github"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.TelegramAuthentication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case google
        case apple
        case x
        case telegram
        case github
        case other(String)
    }
}
