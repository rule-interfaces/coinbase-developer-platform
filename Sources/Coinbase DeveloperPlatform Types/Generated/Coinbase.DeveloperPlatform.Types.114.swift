import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permit2AllowancePayload: Hashable, Sendable, JSON.Coded {
        @Named("payloadId")
        public var payloadId: String
        public let type: Coinbase.DeveloperPlatform.Permit2AllowancePayload.TypeValue
        public var data: Coinbase.DeveloperPlatform.EIP712Message

        public init(payloadId: String, data: Coinbase.DeveloperPlatform.EIP712Message) {
            self.payloadId = payloadId
            self.data = data
            self.type = .permit2
        }

        private init(payloadId: String, type: Coinbase.DeveloperPlatform.Permit2AllowancePayload.TypeValue, data: Coinbase.DeveloperPlatform.EIP712Message) {
            self.payloadId = payloadId
            self.type = type
            self.data = data
        }
    }
}

extension Coinbase.DeveloperPlatform.Permit2AllowancePayload.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.Permit2AllowancePayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permit2
    }
}
