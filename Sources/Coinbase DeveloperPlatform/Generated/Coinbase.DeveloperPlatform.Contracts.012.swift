public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types_1

extension Coinbase.DeveloperPlatform.Path {
    public struct Disbursements: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var disbursements: Coinbase.DeveloperPlatform.Path.Disbursements { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Disbursements {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        status: CoinbaseDeveloperPlatformContracts1.Disbursements.Request.ListQuery.Status? = nil,
        sourceAccountId: String? = nil,
        externalReferenceId: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Disbursements.Reply.List {
        try await self.contract.disbursements.list(
            CoinbaseDeveloperPlatformContracts1.Disbursements.Request.ListQuery(
                pageSize: pageSize,
                pageToken: pageToken,
                status: status,
                sourceAccountId: sourceAccountId,
                externalReferenceId: externalReferenceId
            )
        )
    }

    public func create(
        source: Coinbase.DeveloperPlatform.TransfersAccount,
        target: Coinbase.DeveloperPlatform.DisbursementTarget,
        amount: String,
        asset: String,
        reason: String? = nil,
        externalReferenceId: String? = nil,
        customerDisplay: CoinbaseDeveloperPlatformContracts1.Disbursements.Request.Create.CustomerDisplay? = nil,
        metadata: [String: String]? = nil,
        compliance: Coinbase.DeveloperPlatform.DisbursementCompliance? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Disbursement {
        try await self.contract.disbursements.create(
            CoinbaseDeveloperPlatformContracts1.Disbursements.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.Disbursements.Request.Create(
                source: source,
                target: target,
                amount: amount,
                asset: asset,
                reason: reason,
                externalReferenceId: externalReferenceId,
                customerDisplay: customerDisplay,
                metadata: metadata,
                compliance: compliance
            )
        )
    }
}
