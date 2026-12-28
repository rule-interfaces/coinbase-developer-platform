public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeveloperJWTAuthentication: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.DeveloperJWTAuthentication.TypeValue
        public var kid: String
        public var sub: String

        public init(kid: String, sub: String) {
            self.kid = kid
            self.sub = sub
            self.type = .jwt
        }

        private init(type: Coinbase.DeveloperPlatform.DeveloperJWTAuthentication.TypeValue, kid: String, sub: String) {
            self.type = type
            self.kid = kid
            self.sub = sub
        }
    }
}

extension Coinbase.DeveloperPlatform.DeveloperJWTAuthentication.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.DeveloperJWTAuthentication {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwt
    }
}
