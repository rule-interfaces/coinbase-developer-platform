public import Coder
public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339

extension Coinbase.DeveloperPlatform.Path {
    public struct Mandates: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var mandates: Coinbase.DeveloperPlatform.Path.Mandates { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Mandates {
    public func list(
        address: String? = nil,
        network: CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery.Network? = nil,
        status: CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery.Status? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Mandates.Reply.List {
        try await self.contract.mandates.list(
            CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery(address: address, network: network, status: status, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        asset: String,
        policy: Coinbase.DeveloperPlatform.MandatePolicy? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        approvalRedirect: Coinbase.DeveloperPlatform.PaymentRedirect? = nil,
        revocationRedirect: Coinbase.DeveloperPlatform.PaymentRedirect? = nil,
        customerDisplay: Coinbase.DeveloperPlatform.MandateCustomerDisplay? = nil,
        metadata: [String: String]? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Mandate {
        try await self.contract.mandates.create(
            CoinbaseDeveloperPlatformContracts1.Mandates.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.Mandates.Request.Create(
                asset: asset,
                policy: policy,
                expiresAt: expiresAt,
                approvalRedirect: approvalRedirect,
                revocationRedirect: revocationRedirect,
                customerDisplay: customerDisplay,
                metadata: metadata
            )
        )
    }
}
