public import JSON

extension Coinbase.DeveloperPlatform {
    public enum RateLimitUsage: Hashable, Sendable, JSON.Coded {
        indirect case rateLimitCountUsage(Coinbase.DeveloperPlatform.RateLimitCountUsage)
        indirect case rateLimitValueUsage(Coinbase.DeveloperPlatform.RateLimitValueUsage)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.RateLimitUsage {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("value") { return .rateLimitValueUsage(try Coinbase.DeveloperPlatform.RateLimitValueUsage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("count") { return .rateLimitCountUsage(try Coinbase.DeveloperPlatform.RateLimitCountUsage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rateLimitCountUsage(let value): try Coinbase.DeveloperPlatform.RateLimitCountUsage.coder.json(value)
                case .rateLimitValueUsage(let value): try Coinbase.DeveloperPlatform.RateLimitValueUsage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
