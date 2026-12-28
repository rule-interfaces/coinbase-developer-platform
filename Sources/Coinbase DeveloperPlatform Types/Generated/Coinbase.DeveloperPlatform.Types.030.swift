public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var scope: Coinbase.DeveloperPlatform.Policy.Scope
        public var rules: [Coinbase.DeveloperPlatform.Rule]
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var description: String?
        public var status: Coinbase.DeveloperPlatform.Policy.Status?
        @Named("pausedAt")
        public var pausedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("resumeAt")
        public var resumeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            scope: Coinbase.DeveloperPlatform.Policy.Scope,
            rules: [Coinbase.DeveloperPlatform.Rule],
            createdAt: String,
            updatedAt: String,
            description: String? = nil,
            status: Coinbase.DeveloperPlatform.Policy.Status? = nil,
            pausedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resumeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.scope = scope
            self.rules = rules
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.status = status
            self.pausedAt = pausedAt
            self.resumeAt = resumeAt
        }
    }
}

extension Coinbase.DeveloperPlatform.Policy.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "project": .project
            case "account": .account
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .project: "project"
        case .account: "account"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.Policy.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.Policy {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case account
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.Policy {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}
