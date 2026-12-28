import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookSubscriptionListResponse: Hashable, Sendable, JSON.Coded {
        public var subscriptions: [Coinbase.DeveloperPlatform.WebhookSubscriptionResponse]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(subscriptions: [Coinbase.DeveloperPlatform.WebhookSubscriptionResponse], nextPageToken: String? = nil) {
            self.subscriptions = subscriptions
            self.nextPageToken = nextPageToken
        }
    }
}
