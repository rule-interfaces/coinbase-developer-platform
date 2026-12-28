public import Coinbase_DeveloperPlatform_Types_1
public import JSON

extension Coinbase.DeveloperPlatform {
    public enum PaymentMethodsPaymentMethod: Hashable, Sendable, JSON.Coded {
        indirect case fedwirePaymentMethod(Coinbase.DeveloperPlatform.FedwirePaymentMethod)
        indirect case swiftPaymentMethod(Coinbase.DeveloperPlatform.SwiftPaymentMethod)
        indirect case sepaPaymentMethod(Coinbase.DeveloperPlatform.SepaPaymentMethod)
        case other(JSON)
    }
}

extension Coinbase.DeveloperPlatform.PaymentMethodsPaymentMethod {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["paymentRail"] == .string("fedwire") { return .fedwirePaymentMethod(try Coinbase.DeveloperPlatform.FedwirePaymentMethod.coder.parse(json: json)) }
                if json.isObject && json["paymentRail"] == .string("swift") { return .swiftPaymentMethod(try Coinbase.DeveloperPlatform.SwiftPaymentMethod.coder.parse(json: json)) }
                if json.isObject && json["paymentRail"] == .string("sepa") { return .sepaPaymentMethod(try Coinbase.DeveloperPlatform.SepaPaymentMethod.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fedwirePaymentMethod(let value): try Coinbase.DeveloperPlatform.FedwirePaymentMethod.coder.json(value)
                case .swiftPaymentMethod(let value): try Coinbase.DeveloperPlatform.SwiftPaymentMethod.coder.json(value)
                case .sepaPaymentMethod(let value): try Coinbase.DeveloperPlatform.SepaPaymentMethod.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
