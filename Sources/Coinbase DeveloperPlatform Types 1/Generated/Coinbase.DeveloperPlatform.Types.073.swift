import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerAddress: Hashable, Sendable, JSON.Coded {
        public var line1: String?
        public var line2: String?
        public var city: String?
        public var state: String?
        @Named("postCode")
        public var postCode: String?
        @Named("countryCode")
        public var countryCode: String?

        public init(line1: String? = nil, line2: String? = nil, city: String? = nil, state: String? = nil, postCode: String? = nil, countryCode: String? = nil) {
            self.line1 = line1
            self.line2 = line2
            self.city = city
            self.state = state
            self.postCode = postCode
            self.countryCode = countryCode
        }
    }
}
