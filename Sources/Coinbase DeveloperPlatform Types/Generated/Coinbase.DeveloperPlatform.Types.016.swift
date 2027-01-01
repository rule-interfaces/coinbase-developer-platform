public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopUpLink: Hashable, Sendable, JSON.Coded {
        @Named("topUpLinkId")
        public var topUpLinkId: String
        @Named("topUpAmount")
        public var topUpAmount: String
        public let asset: Coinbase.DeveloperPlatform.TopUpLink.Asset
        @Named("customerDisplay")
        public var customerDisplay: Coinbase.DeveloperPlatform.TopUpCustomerDisplay
        @Named("topUpUrl")
        public var topUpUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("orderTotalAmount")
        public var orderTotalAmount: String?
        @Named("redirectUrl")
        public var redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            topUpLinkId: String,
            topUpAmount: String,
            customerDisplay: Coinbase.DeveloperPlatform.TopUpCustomerDisplay,
            topUpUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            orderTotalAmount: String? = nil,
            redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.topUpLinkId = topUpLinkId
            self.topUpAmount = topUpAmount
            self.customerDisplay = customerDisplay
            self.topUpUrl = topUpUrl
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.orderTotalAmount = orderTotalAmount
            self.redirectUrl = redirectUrl
            self.asset = .usdc
        }

        private init(
            topUpLinkId: String,
            topUpAmount: String,
            asset: Coinbase.DeveloperPlatform.TopUpLink.Asset,
            customerDisplay: Coinbase.DeveloperPlatform.TopUpCustomerDisplay,
            topUpUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            orderTotalAmount: String?,
            redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        ) {
            self.topUpLinkId = topUpLinkId
            self.topUpAmount = topUpAmount
            self.asset = asset
            self.customerDisplay = customerDisplay
            self.topUpUrl = topUpUrl
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.orderTotalAmount = orderTotalAmount
            self.redirectUrl = redirectUrl
        }
    }
}

extension Coinbase.DeveloperPlatform.TopUpLink.Asset {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.TopUpLink {
    public enum Asset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usdc
    }
}
