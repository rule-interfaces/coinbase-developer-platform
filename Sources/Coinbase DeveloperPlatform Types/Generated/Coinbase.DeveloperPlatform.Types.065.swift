import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserOperationReceipt: Hashable, Sendable, JSON.Coded {
        public var revert: Coinbase.DeveloperPlatform.UserOperationReceiptRevert?
        @Named("transactionHash")
        public var transactionHash: String?
        @Named("blockHash")
        public var blockHash: String?
        @Named("blockNumber")
        public var blockNumber: Int64?
        @Named("gasUsed")
        public var gasUsed: String?

        public init(revert: Coinbase.DeveloperPlatform.UserOperationReceiptRevert? = nil, transactionHash: String? = nil, blockHash: String? = nil, blockNumber: Int64? = nil, gasUsed: String? = nil) {
            self.revert = revert
            self.transactionHash = transactionHash
            self.blockHash = blockHash
            self.blockNumber = blockNumber
            self.gasUsed = gasUsed
        }
    }
}
