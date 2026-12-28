import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEventResponseDetail: Hashable, Sendable, JSON.Coded {
        @Named("httpCode")
        public var httpCode: Int64?
        @Named("elapsedTimeMs")
        public var elapsedTimeMs: Int64?
        public var body: String?
        @Named("errorName")
        public var errorName: String?

        public init(httpCode: Int64? = nil, elapsedTimeMs: Int64? = nil, body: String? = nil, errorName: String? = nil) {
            self.httpCode = httpCode
            self.elapsedTimeMs = elapsedTimeMs
            self.body = body
            self.errorName = errorName
        }
    }
}
