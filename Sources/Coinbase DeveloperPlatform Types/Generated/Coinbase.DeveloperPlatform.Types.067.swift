import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402V2PaymentPayload: Hashable, Sendable, JSON.Coded {
        @Named("x402Version")
        public var x402Version: Int64
        public var payload: Coinbase.DeveloperPlatform.X402V2PaymentPayload.Payload
        public var accepted: Coinbase.DeveloperPlatform.X402V2PaymentRequirements
        public var resource: Coinbase.DeveloperPlatform.X402ResourceInfo?
        public var extensions: JSON?

        public init(
            x402Version: Int64,
            payload: Coinbase.DeveloperPlatform.X402V2PaymentPayload.Payload,
            accepted: Coinbase.DeveloperPlatform.X402V2PaymentRequirements,
            resource: Coinbase.DeveloperPlatform.X402ResourceInfo? = nil,
            extensions: JSON? = nil
        ) {
            self.x402Version = x402Version
            self.payload = payload
            self.accepted = accepted
            self.resource = resource
            self.extensions = extensions
        }
    }
}

extension Coinbase.DeveloperPlatform.X402V2PaymentPayload.Payload {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["signature", "authorization"]) {
                    return .x402ExactEvmPayload(try Coinbase.DeveloperPlatform.X402ExactEvmPayload.coder.parse(json: json))
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["signature", "permit2Authorization"]) {
                    do throws(JSON.Error) {
                        return .x402ExactEvmPermit2Payload(try Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["signature", "permit2Authorization"]) {
                    return .x402UptoEvmPermit2Payload(try Coinbase.DeveloperPlatform.X402UptoEvmPermit2Payload.coder.parse(json: json))
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["transaction"]) {
                    return .x402ExactSolanaPayload(try Coinbase.DeveloperPlatform.X402ExactSolanaPayload.coder.parse(json: json))
                }
                if json.isObject { return .x402BatchSettlementEvmPayload(try Coinbase.DeveloperPlatform.X402BatchSettlementEvmPayload.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .x402ExactEvmPayload(let value): try Coinbase.DeveloperPlatform.X402ExactEvmPayload.coder.json(value)
                case .x402ExactEvmPermit2Payload(let value): try Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload.coder.json(value)
                case .x402ExactSolanaPayload(let value): try Coinbase.DeveloperPlatform.X402ExactSolanaPayload.coder.json(value)
                case .x402UptoEvmPermit2Payload(let value): try Coinbase.DeveloperPlatform.X402UptoEvmPermit2Payload.coder.json(value)
                case .x402BatchSettlementEvmPayload(let value): try Coinbase.DeveloperPlatform.X402BatchSettlementEvmPayload.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.X402V2PaymentPayload {
    public enum Payload: Hashable, Sendable, JSON.Coded {
        indirect case x402ExactEvmPayload(Coinbase.DeveloperPlatform.X402ExactEvmPayload)
        indirect case x402ExactEvmPermit2Payload(Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload)
        indirect case x402ExactSolanaPayload(Coinbase.DeveloperPlatform.X402ExactSolanaPayload)
        indirect case x402UptoEvmPermit2Payload(Coinbase.DeveloperPlatform.X402UptoEvmPermit2Payload)
        indirect case x402BatchSettlementEvmPayload(Coinbase.DeveloperPlatform.X402BatchSettlementEvmPayload)
        case other(JSON)
    }
}
