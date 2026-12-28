import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookDeliveryListResponse: Hashable, Sendable, JSON.Coded {
        public var deliveries: [Coinbase.DeveloperPlatform.WebhookDeliveryResponse]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(deliveries: [Coinbase.DeveloperPlatform.WebhookDeliveryResponse], nextPageToken: String? = nil) {
            self.deliveries = deliveries
            self.nextPageToken = nextPageToken
        }
    }
}
