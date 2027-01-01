public import Coder
public import Coinbase_DeveloperPlatform_Contracts_1
public import Coinbase_DeveloperPlatform_Types_1
public import Email
public import IETF_RFC_3339

extension Coinbase.DeveloperPlatform.Path {
    public struct Transfers: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API
    }
}

extension Coinbase.DeveloperPlatform.Path {
    public var transfers: Coinbase.DeveloperPlatform.Path.Transfers { .init(contract: contract) }
}

extension Coinbase.DeveloperPlatform.Path.Transfers {
    public func list(
        status: CoinbaseDeveloperPlatformContracts1.Transfers.Request.ListQuery.Status? = nil,
        accountId: String? = nil,
        sourceAccountId: String? = nil,
        targetAccountId: String? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sourceAsset: String? = nil,
        targetAsset: String? = nil,
        sourceAddress: String? = nil,
        targetAddress: String? = nil,
        targetEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
        transferId: String? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Transfers.Reply.List {
        try await self.contract.transfers.list(
            CoinbaseDeveloperPlatformContracts1.Transfers.Request.ListQuery(
                status: status,
                accountId: accountId,
                sourceAccountId: sourceAccountId,
                targetAccountId: targetAccountId,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                updatedAfter: updatedAfter,
                updatedBefore: updatedBefore,
                sourceAsset: sourceAsset,
                targetAsset: targetAsset,
                sourceAddress: sourceAddress,
                targetAddress: targetAddress,
                targetEmail: targetEmail,
                transferId: transferId,
                pageSize: pageSize,
                pageToken: pageToken
            )
        )
    }

    public func create(
        source: Coinbase.DeveloperPlatform.TransfersAccount,
        target: Coinbase.DeveloperPlatform.TransferTarget,
        amount: String,
        asset: String,
        execute: Bool,
        amountType: CoinbaseDeveloperPlatformContracts1.Transfers.Request.Create.AmountType? = nil,
        validateOnly: Bool? = nil,
        metadata: [String: String]? = nil,
        travelRule: Coinbase.DeveloperPlatform.TravelRule? = nil,
        xIdempotencyKey: String? = nil
    ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Transfer {
        try await self.contract.transfers.create(
            CoinbaseDeveloperPlatformContracts1.Transfers.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            CoinbaseDeveloperPlatformContracts1.Transfers.Request.Create(
                source: source,
                target: target,
                amount: amount,
                asset: asset,
                execute: execute,
                amountType: amountType,
                validateOnly: validateOnly,
                metadata: metadata,
                travelRule: travelRule
            )
        )
    }
}
