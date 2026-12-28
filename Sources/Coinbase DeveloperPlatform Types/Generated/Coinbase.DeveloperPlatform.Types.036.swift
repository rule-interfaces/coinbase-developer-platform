public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEventListResponse: Hashable, Sendable, JSON.Coded {
        public var events: [Coinbase.DeveloperPlatform.WebhookEventResponse]

        public init(events: [Coinbase.DeveloperPlatform.WebhookEventResponse]) {
            self.events = events
        }
    }
}
