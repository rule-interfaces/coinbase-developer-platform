public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Reply.List
            func create(
                _ query: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.CreateQuery,
                _ headers: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Policy
            func get(
                policyId: String,
                _ query: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.GetQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Policy
            func replace(
                policyId: String,
                _ query: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceQuery,
                _ headers: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Replace
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Policy
            func delete(
                policyId: String,
                _ query: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteQuery,
                _ headers: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteHeaders
            ) async throws(Coinbase.DeveloperPlatform.Failure)
            func pause(
                policyId: String,
                _ query: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseQuery,
                _ headers: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Pause
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Policy
            func resume(
                policyId: String,
                _ query: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeQuery,
                _ headers: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeHeaders
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Policy
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/policy-engine/policies"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/policy-engine/policies"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.CreateQuery.self)
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/policy-engine/policies"
        \.policyId
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.GetQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "platform/v2/policy-engine/policies"
        \.policyId
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceQuery.self)
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Replace.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "platform/v2/policy-engine/policies"
        \.policyId
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteQuery.self)
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteHeaders.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/policy-engine/policies"
        \.policyId
        "pause"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseQuery.self)
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Pause.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/policy-engine/policies"
        \.policyId
        "resume"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeQuery.self)
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeHeaders.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("groupType")
        public var groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ListQuery.GroupType?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        public var scope: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ListQuery.Scope?

        public init(
            groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ListQuery.GroupType? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            scope: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ListQuery.Scope? = nil
        ) {
            self.groupType = groupType
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.scope = scope
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("groupType")
        public var groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.CreateQuery.GroupType?

        public init(groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.CreateQuery.GroupType? = nil) {
            self.groupType = groupType
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var scope: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Create.Scope
        public var rules: [Coinbase.DeveloperPlatform.Rule]
        public var description: String?

        public init(scope: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Create.Scope, rules: [Coinbase.DeveloperPlatform.Rule], description: String? = nil) {
            self.scope = scope
            self.rules = rules
            self.description = description
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("groupType")
        public var groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.GetQuery.GroupType?

        public init(groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.GetQuery.GroupType? = nil) {
            self.groupType = groupType
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("groupType")
        public var groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceQuery.GroupType?

        public init(groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceQuery.GroupType? = nil) {
            self.groupType = groupType
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var rules: [Coinbase.DeveloperPlatform.Rule]
        public var description: String?

        public init(rules: [Coinbase.DeveloperPlatform.Rule], description: String? = nil) {
            self.rules = rules
            self.description = description
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("groupType")
        public var groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteQuery.GroupType?

        public init(groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteQuery.GroupType? = nil) {
            self.groupType = groupType
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct PauseQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("groupType")
        public var groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseQuery.GroupType?

        public init(groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseQuery.GroupType? = nil) {
            self.groupType = groupType
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    public struct PauseHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pause: Hashable, Sendable, JSON.Coded {
        @Named("resumeAt")
        public var resumeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(resumeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.resumeAt = resumeAt
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ResumeQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("groupType")
        public var groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeQuery.GroupType?

        public init(groupType: CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeQuery.GroupType? = nil) {
            self.groupType = groupType
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request {
    public struct ResumeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var policies: [Coinbase.DeveloperPlatform.Policy]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(policies: [Coinbase.DeveloperPlatform.Policy], nextPageToken: String? = nil) {
            self.policies = policies
            self.nextPageToken = nextPageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ListQuery.GroupType {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ListQuery.Scope {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ListQuery {
    public enum GroupType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case project
        case entity
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ListQuery {
    public enum Scope: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case project
        case account
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.CreateQuery.GroupType {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.CreateQuery {
    public enum GroupType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case project
        case entity
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Create.Scope {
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

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.Create {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case account
        case other(String)
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.GetQuery.GroupType {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.GetQuery {
    public enum GroupType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case project
        case entity
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceQuery.GroupType {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceQuery {
    public enum GroupType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case project
        case entity
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ReplaceHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteQuery.GroupType {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteQuery {
    public enum GroupType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case project
        case entity
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.DeleteHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseQuery.GroupType {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseQuery {
    public enum GroupType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case project
        case entity
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.PauseHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeQuery.GroupType {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeQuery {
    public enum GroupType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case project
        case entity
    }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies.Request.ResumeHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}
