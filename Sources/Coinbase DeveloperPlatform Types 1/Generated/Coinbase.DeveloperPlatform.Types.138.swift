public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatedPolicy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var scope: Coinbase.DeveloperPlatform.EvaluatedPolicy.Scope
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(id: String, scope: Coinbase.DeveloperPlatform.EvaluatedPolicy.Scope, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.id = id
            self.scope = scope
            self.updatedAt = updatedAt
        }
    }
}

extension Coinbase.DeveloperPlatform.EvaluatedPolicy.Scope {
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

extension Coinbase.DeveloperPlatform.EvaluatedPolicy {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case account
        case other(String)
    }
}
