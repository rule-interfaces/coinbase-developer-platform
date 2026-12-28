public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserOperationReceiptRevert: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var message: String

        public init(data: String, message: String) {
            self.data = data
            self.message = message
        }
    }
}
