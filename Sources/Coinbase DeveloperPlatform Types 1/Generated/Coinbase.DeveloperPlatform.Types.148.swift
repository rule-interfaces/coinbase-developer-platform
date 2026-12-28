public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402ValidateCheck: Hashable, Sendable, JSON.Coded {
        public var check: Coinbase.DeveloperPlatform.X402ValidateCheck.Check
        public var passed: Bool
        public var detail: String
        public var severity: Coinbase.DeveloperPlatform.X402ValidateCheck.Severity
        public var expected: String?
        public var actual: String?

        public init(
            check: Coinbase.DeveloperPlatform.X402ValidateCheck.Check,
            passed: Bool,
            detail: String,
            severity: Coinbase.DeveloperPlatform.X402ValidateCheck.Severity,
            expected: String? = nil,
            actual: String? = nil
        ) {
            self.check = check
            self.passed = passed
            self.detail = detail
            self.severity = severity
            self.expected = expected
            self.actual = actual
        }
    }
}

extension Coinbase.DeveloperPlatform.X402ValidateCheck.Check {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "reachable": .reachable
            case "returns_402": .returns402
            case "has_bazaar_extension": .hasBazaarExtension
            case "parse": .parse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reachable: "reachable"
        case .returns402: "returns_402"
        case .hasBazaarExtension: "has_bazaar_extension"
        case .parse: "parse"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.X402ValidateCheck.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "required": .required
            case "advisory": .advisory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "required"
        case .advisory: "advisory"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.X402ValidateCheck {
    public enum Check: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reachable
        case returns402
        case hasBazaarExtension
        case parse
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.X402ValidateCheck {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case advisory
        case other(String)
    }
}
