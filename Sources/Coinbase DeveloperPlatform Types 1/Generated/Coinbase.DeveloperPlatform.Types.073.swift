import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerAddress: Hashable, Sendable, JSON.Coded {
        public var line1: JSON?
        public var line2: JSON?
        public var city: JSON?
        public var state: JSON?
        @Named("postCode")
        public var postCode: JSON?
        @Named("countryCode")
        public var countryCode: String?

        public init(line1: JSON? = nil, line2: JSON? = nil, city: JSON? = nil, state: JSON? = nil, postCode: JSON? = nil, countryCode: String? = nil) {
            self.line1 = line1
            self.line2 = line2
            self.city = city
            self.state = state
            self.postCode = postCode
            self.countryCode = countryCode
        }
    }
}
