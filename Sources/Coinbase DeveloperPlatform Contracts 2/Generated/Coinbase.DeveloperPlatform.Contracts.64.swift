public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deliveries: Deliveries.Interface, Sendable {
        public protocol Interface {
            func list(
                subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Deliveries.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookDeliveryListResponse
            func get(subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, deliveryId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.WebhookDeliveryResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Deliveries: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Deliveries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/data/webhooks/subscriptions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "deliveries"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Deliveries.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Deliveries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/data/webhooks/subscriptions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "deliveries"
        \.deliveryId
    }
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Deliveries {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Deliveries.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("matchId")
        public var matchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, matchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.matchId = matchId
        }
    }
}
