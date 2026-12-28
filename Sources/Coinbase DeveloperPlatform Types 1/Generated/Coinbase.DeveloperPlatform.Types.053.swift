import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnrampOrder: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("paymentTotal")
        public var paymentTotal: String
        @Named("paymentSubtotal")
        public var paymentSubtotal: String
        @Named("paymentCurrency")
        public var paymentCurrency: String
        @Named("paymentMethod")
        public var paymentMethod: Coinbase.DeveloperPlatform.OnrampOrder.PaymentMethod
        @Named("purchaseAmount")
        public var purchaseAmount: String
        @Named("purchaseCurrency")
        public var purchaseCurrency: String
        public var fees: [Coinbase.DeveloperPlatform.OnrampOrderFee]
        @Named("exchangeRate")
        public var exchangeRate: String
        @Named("destinationAddress")
        public var destinationAddress: String
        @Named("destinationNetwork")
        public var destinationNetwork: String
        public var status: Coinbase.DeveloperPlatform.OnrampOrder.Status
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("txHash")
        public var txHash: String?
        @Named("partnerUserRef")
        public var partnerUserRef: String?
        @Named("partnerId")
        public var partnerId: String?

        public init(
            orderId: String,
            paymentTotal: String,
            paymentSubtotal: String,
            paymentCurrency: String,
            paymentMethod: Coinbase.DeveloperPlatform.OnrampOrder.PaymentMethod,
            purchaseAmount: String,
            purchaseCurrency: String,
            fees: [Coinbase.DeveloperPlatform.OnrampOrderFee],
            exchangeRate: String,
            destinationAddress: String,
            destinationNetwork: String,
            status: Coinbase.DeveloperPlatform.OnrampOrder.Status,
            createdAt: String,
            updatedAt: String,
            txHash: String? = nil,
            partnerUserRef: String? = nil,
            partnerId: String? = nil
        ) {
            self.orderId = orderId
            self.paymentTotal = paymentTotal
            self.paymentSubtotal = paymentSubtotal
            self.paymentCurrency = paymentCurrency
            self.paymentMethod = paymentMethod
            self.purchaseAmount = purchaseAmount
            self.purchaseCurrency = purchaseCurrency
            self.fees = fees
            self.exchangeRate = exchangeRate
            self.destinationAddress = destinationAddress
            self.destinationNetwork = destinationNetwork
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.txHash = txHash
            self.partnerUserRef = partnerUserRef
            self.partnerId = partnerId
        }
    }
}

extension Coinbase.DeveloperPlatform.OnrampOrder.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GUEST_CHECKOUT_APPLE_PAY": .guestCheckoutApplePay
            case "GUEST_CHECKOUT_GOOGLE_PAY": .guestCheckoutGooglePay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .guestCheckoutApplePay: "GUEST_CHECKOUT_APPLE_PAY"
        case .guestCheckoutGooglePay: "GUEST_CHECKOUT_GOOGLE_PAY"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.OnrampOrder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONRAMP_ORDER_STATUS_PENDING_AUTH": .onrampOrderStatusPendingAuth
            case "ONRAMP_ORDER_STATUS_PENDING_VERIFICATION": .onrampOrderStatusPendingVerification
            case "ONRAMP_ORDER_STATUS_PENDING_PAYMENT": .onrampOrderStatusPendingPayment
            case "ONRAMP_ORDER_STATUS_PROCESSING": .onrampOrderStatusProcessing
            case "ONRAMP_ORDER_STATUS_COMPLETED": .onrampOrderStatusCompleted
            case "ONRAMP_ORDER_STATUS_FAILED": .onrampOrderStatusFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onrampOrderStatusPendingAuth: "ONRAMP_ORDER_STATUS_PENDING_AUTH"
        case .onrampOrderStatusPendingVerification: "ONRAMP_ORDER_STATUS_PENDING_VERIFICATION"
        case .onrampOrderStatusPendingPayment: "ONRAMP_ORDER_STATUS_PENDING_PAYMENT"
        case .onrampOrderStatusProcessing: "ONRAMP_ORDER_STATUS_PROCESSING"
        case .onrampOrderStatusCompleted: "ONRAMP_ORDER_STATUS_COMPLETED"
        case .onrampOrderStatusFailed: "ONRAMP_ORDER_STATUS_FAILED"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.OnrampOrder {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case guestCheckoutApplePay
        case guestCheckoutGooglePay
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.OnrampOrder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onrampOrderStatusPendingAuth
        case onrampOrderStatusPendingVerification
        case onrampOrderStatusPendingPayment
        case onrampOrderStatusProcessing
        case onrampOrderStatusCompleted
        case onrampOrderStatusFailed
        case other(String)
    }
}
