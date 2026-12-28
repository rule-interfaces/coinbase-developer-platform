public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitingObservation: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.RateLimitingObservation.TypeValue
        public var scope: Coinbase.DeveloperPlatform.RateLimitingObservation.Scope
        public var usage: Coinbase.DeveloperPlatform.RateLimitUsage

        public init(scope: Coinbase.DeveloperPlatform.RateLimitingObservation.Scope, usage: Coinbase.DeveloperPlatform.RateLimitUsage) {
            self.scope = scope
            self.usage = usage
            self.type = .rateLimiting
        }

        private init(
            type: Coinbase.DeveloperPlatform.RateLimitingObservation.TypeValue,
            scope: Coinbase.DeveloperPlatform.RateLimitingObservation.Scope,
            usage: Coinbase.DeveloperPlatform.RateLimitUsage
        ) {
            self.type = type
            self.scope = scope
            self.usage = usage
        }
    }
}

extension Coinbase.DeveloperPlatform.RateLimitingObservation.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.RateLimitingObservation.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "project": .project
            case "end_user": .endUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .project: "project"
        case .endUser: "end_user"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.RateLimitingObservation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimiting
    }
}

extension Coinbase.DeveloperPlatform.RateLimitingObservation {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case endUser
        case other(String)
    }
}
