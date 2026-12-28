import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BorrowProductVenue: Hashable, Sendable, JSON.Coded {
        @Named("venueId")
        public var venueId: String
        @Named("entrypointAddress")
        public var entrypointAddress: String
        public var name: String

        public init(venueId: String, entrypointAddress: String, name: String) {
            self.venueId = venueId
            self.entrypointAddress = entrypointAddress
            self.name = name
        }
    }
}
