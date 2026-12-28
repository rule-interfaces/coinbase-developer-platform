import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookMatchListResponse: Hashable, Sendable, JSON.Coded {
        public var matches: [Coinbase.DeveloperPlatform.WebhookMatchResponse]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(matches: [Coinbase.DeveloperPlatform.WebhookMatchResponse], nextPageToken: String? = nil) {
            self.matches = matches
            self.nextPageToken = nextPageToken
        }
    }
}
