public import JSON

extension Coinbase.DeveloperPlatform {
    public enum AuthenticationMethod: Hashable, Sendable, JSON.Coded {
        indirect case emailAuthentication(Coinbase.DeveloperPlatform.EmailAuthentication)
        indirect case smsAuthentication(Coinbase.DeveloperPlatform.SmsAuthentication)
        indirect case developerJwtAuthentication(Coinbase.DeveloperPlatform.DeveloperJWTAuthentication)
        indirect case oAuth2Authentication(Coinbase.DeveloperPlatform.OAuth2Authentication)
        indirect case telegramAuthentication(Coinbase.DeveloperPlatform.TelegramAuthentication)
        indirect case siweAuthentication(Coinbase.DeveloperPlatform.SiweAuthentication)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.AuthenticationMethod {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("jwt") { return .developerJwtAuthentication(try Coinbase.DeveloperPlatform.DeveloperJWTAuthentication.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("email") { return .emailAuthentication(try Coinbase.DeveloperPlatform.EmailAuthentication.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sms") { return .smsAuthentication(try Coinbase.DeveloperPlatform.SmsAuthentication.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("siwe") { return .siweAuthentication(try Coinbase.DeveloperPlatform.SiweAuthentication.coder.parse(json: json)) }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["type", "id", "authDate"]) {
                    return .telegramAuthentication(try Coinbase.DeveloperPlatform.TelegramAuthentication.coder.parse(json: json))
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["type", "sub"]) { return .oAuth2Authentication(try Coinbase.DeveloperPlatform.OAuth2Authentication.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .emailAuthentication(let value): try Coinbase.DeveloperPlatform.EmailAuthentication.coder.json(value)
                case .smsAuthentication(let value): try Coinbase.DeveloperPlatform.SmsAuthentication.coder.json(value)
                case .developerJwtAuthentication(let value): try Coinbase.DeveloperPlatform.DeveloperJWTAuthentication.coder.json(value)
                case .oAuth2Authentication(let value): try Coinbase.DeveloperPlatform.OAuth2Authentication.coder.json(value)
                case .telegramAuthentication(let value): try Coinbase.DeveloperPlatform.TelegramAuthentication.coder.json(value)
                case .siweAuthentication(let value): try Coinbase.DeveloperPlatform.SiweAuthentication.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
