public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Matches: Matches.Interface, Sendable {
        public protocol Interface {
            func list(
                subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookMatchListResponse
            func get(
                subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                matchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookMatchResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/data/webhooks/subscriptions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "matches"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/data/webhooks/subscriptions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "matches"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("eventId")
        public var eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("minCreatedAt")
        public var minCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("maxCreatedAt")
        public var maxCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("eventTypes")
        public var eventTypes: String?
        public var status: CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches.Request.ListQuery.Status?

        public init(
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            minCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventTypes: String? = nil,
            status: CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches.Request.ListQuery.Status? = nil
        ) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.eventId = eventId
            self.minCreatedAt = minCreatedAt
            self.maxCreatedAt = maxCreatedAt
            self.eventTypes = eventTypes
            self.status = status
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case retrying
        case abandoned
        case succeeded
        case failed
    }
}
