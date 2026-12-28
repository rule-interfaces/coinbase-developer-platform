public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402ValidateResponse: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var preflight: [Coinbase.DeveloperPlatform.X402ValidateCheck]
        public var simulation: Coinbase.DeveloperPlatform.X402ValidateSimulation
        @Named("statusCode")
        public var statusCode: Int64?
        @Named("x402Version")
        public var x402Version: Int64?
        @Named("paymentRequirements")
        public var paymentRequirements: Coinbase.DeveloperPlatform.X402ValidateResponse.PaymentRequirements?
        @Named("bazaarExtension")
        public var bazaarExtension: JSON?
        public var index: Coinbase.DeveloperPlatform.X402ValidateResponse.Index?

        public init(
            valid: Bool,
            preflight: [Coinbase.DeveloperPlatform.X402ValidateCheck],
            simulation: Coinbase.DeveloperPlatform.X402ValidateSimulation,
            statusCode: Int64? = nil,
            x402Version: Int64? = nil,
            paymentRequirements: Coinbase.DeveloperPlatform.X402ValidateResponse.PaymentRequirements? = nil,
            bazaarExtension: JSON? = nil,
            index: Coinbase.DeveloperPlatform.X402ValidateResponse.Index? = nil
        ) {
            self.valid = valid
            self.preflight = preflight
            self.simulation = simulation
            self.statusCode = statusCode
            self.x402Version = x402Version
            self.paymentRequirements = paymentRequirements
            self.bazaarExtension = bazaarExtension
            self.index = index
        }
    }
}

extension Coinbase.DeveloperPlatform.X402ValidateResponse.PaymentRequirements {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scheme"] == .string("exact") { return .x402V1PaymentRequirements(try Coinbase.DeveloperPlatform.X402V1PaymentRequirements.coder.parse(json: json)) }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["scheme", "network", "asset", "amount", "payTo", "maxTimeoutSeconds"]) {
                    return .x402V2PaymentRequirements(try Coinbase.DeveloperPlatform.X402V2PaymentRequirements.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .x402V2PaymentRequirements(let value): try Coinbase.DeveloperPlatform.X402V2PaymentRequirements.coder.json(value)
                case .x402V1PaymentRequirements(let value): try Coinbase.DeveloperPlatform.X402V1PaymentRequirements.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.X402ValidateResponse {
    public enum PaymentRequirements: Hashable, Sendable, JSON.Coded {
        indirect case x402V2PaymentRequirements(Coinbase.DeveloperPlatform.X402V2PaymentRequirements)
        indirect case x402V1PaymentRequirements(Coinbase.DeveloperPlatform.X402V1PaymentRequirements)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.X402ValidateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Index: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("lastCrawledAt")
        public var lastCrawledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var quality: Coinbase.DeveloperPlatform.X402ResourceQuality?

        public init(active: Bool, lastCrawledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, quality: Coinbase.DeveloperPlatform.X402ResourceQuality? = nil) {
            self.active = active
            self.lastCrawledAt = lastCrawledAt
            self.quality = quality
        }
    }
}
