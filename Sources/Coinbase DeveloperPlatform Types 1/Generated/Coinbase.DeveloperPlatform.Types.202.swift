import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Erc20ApprovalPayload: Hashable, Sendable, JSON.Coded {
        @Named("payloadId")
        public var payloadId: String
        public let type: Coinbase.DeveloperPlatform.Erc20ApprovalPayload.TypeValue
        public var data: Coinbase.DeveloperPlatform.Erc20ApprovalPayload.Data

        public init(payloadId: String, data: Coinbase.DeveloperPlatform.Erc20ApprovalPayload.Data) {
            self.payloadId = payloadId
            self.data = data
            self.type = .erc20Approval
        }

        private init(payloadId: String, type: Coinbase.DeveloperPlatform.Erc20ApprovalPayload.TypeValue, data: Coinbase.DeveloperPlatform.Erc20ApprovalPayload.Data) {
            self.payloadId = payloadId
            self.type = type
            self.data = data
        }
    }
}

extension Coinbase.DeveloperPlatform.Erc20ApprovalPayload.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.Erc20ApprovalPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case erc20Approval = "erc20_approval"
    }
}

extension Coinbase.DeveloperPlatform.Erc20ApprovalPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("chainId")
        public var chainId: Int64
        public var to: String
        public var data: String
        public var value: String
        public var gas: String?
        @Named("maxFeePerGas")
        public var maxFeePerGas: String?
        @Named("maxPriorityFeePerGas")
        public var maxPriorityFeePerGas: String?

        public init(chainId: Int64, to: String, data: String, value: String, gas: String? = nil, maxFeePerGas: String? = nil, maxPriorityFeePerGas: String? = nil) {
            self.chainId = chainId
            self.to = to
            self.data = data
            self.value = value
            self.gas = gas
            self.maxFeePerGas = maxFeePerGas
            self.maxPriorityFeePerGas = maxPriorityFeePerGas
        }
    }
}
