public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2Authentication: Hashable, Sendable, JSON.Coded {
        public var type: Coinbase.DeveloperPlatform.OAuth2Authentication.TypeValue
        public var sub: String
        public var email: String?
        public var name: String?
        public var username: String?

        public init(type: Coinbase.DeveloperPlatform.OAuth2Authentication.TypeValue, sub: String, email: String? = nil, name: String? = nil, username: String? = nil) {
            self.type = type
            self.sub = sub
            self.email = email
            self.name = name
            self.username = username
        }
    }
}

extension Coinbase.DeveloperPlatform.OAuth2Authentication.TypeValue {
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

extension Coinbase.DeveloperPlatform.OAuth2Authentication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case google
        case apple
        case x
        case telegram
        case github
        case other(String)
    }
}
