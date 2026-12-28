import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.X402 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settle: Settle.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: CoinbaseDeveloperPlatformContracts2.X402.Settle.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.X402.Settle.Reply.Create
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Settle: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.X402.Settle.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/x402/settle"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.X402.Settle.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Settle {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.X402.Settle.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("x402Version")
        public var x402Version: Int64
        @Named("paymentPayload")
        public var paymentPayload: Coinbase.DeveloperPlatform.X402PaymentPayload
        @Named("paymentRequirements")
        public var paymentRequirements: Coinbase.DeveloperPlatform.X402PaymentRequirements

        public init(x402Version: Int64, paymentPayload: Coinbase.DeveloperPlatform.X402PaymentPayload, paymentRequirements: Coinbase.DeveloperPlatform.X402PaymentRequirements) {
            self.x402Version = x402Version
            self.paymentPayload = paymentPayload
            self.paymentRequirements = paymentRequirements
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Settle {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.X402.Settle.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var payer: String
        public var transaction: String
        public var network: String
        @Named("errorReason")
        public var errorReason: CoinbaseDeveloperPlatformContracts2.X402.Settle.Reply.Create.ErrorReason?
        @Named("errorMessage")
        public var errorMessage: String?
        public var amount: String?
        public var extra: JSON?

        public init(
            success: Bool,
            payer: String,
            transaction: String,
            network: String,
            errorReason: CoinbaseDeveloperPlatformContracts2.X402.Settle.Reply.Create.ErrorReason? = nil,
            errorMessage: String? = nil,
            amount: String? = nil,
            extra: JSON? = nil
        ) {
            self.success = success
            self.payer = payer
            self.transaction = transaction
            self.network = network
            self.errorReason = errorReason
            self.errorMessage = errorMessage
            self.amount = amount
            self.extra = extra
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Settle.Reply.Create.ErrorReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "insufficient_funds": .insufficientFunds
            case "invalid_scheme": .invalidScheme
            case "invalid_network": .invalidNetwork
            case "invalid_x402_version": .invalidX402Version
            case "invalid_payment_requirements": .invalidPaymentRequirements
            case "invalid_payload": .invalidPayload
            case "invalid_exact_evm_payload_authorization_value": .invalidExactEvmPayloadAuthorizationValue
            case "invalid_exact_evm_payload_authorization_value_too_low": .invalidExactEvmPayloadAuthorizationValueTooLow
            case "invalid_exact_evm_payload_authorization_valid_after": .invalidExactEvmPayloadAuthorizationValidAfter
            case "invalid_exact_evm_payload_authorization_valid_before": .invalidExactEvmPayloadAuthorizationValidBefore
            case "invalid_exact_evm_payload_authorization_typed_data_message": .invalidExactEvmPayloadAuthorizationTypedDataMessage
            case "invalid_exact_evm_payload_authorization_from_address_kyt": .invalidExactEvmPayloadAuthorizationFromAddressKyt
            case "invalid_exact_evm_payload_authorization_to_address_kyt": .invalidExactEvmPayloadAuthorizationToAddressKyt
            case "invalid_exact_evm_payload_signature": .invalidExactEvmPayloadSignature
            case "invalid_exact_evm_payload_signature_address": .invalidExactEvmPayloadSignatureAddress
            case "invalid_exact_evm_permit2_payload_allowance_required": .invalidExactEvmPermit2PayloadAllowanceRequired
            case "invalid_exact_evm_permit2_payload_signature": .invalidExactEvmPermit2PayloadSignature
            case "invalid_exact_evm_permit2_payload_deadline": .invalidExactEvmPermit2PayloadDeadline
            case "invalid_exact_evm_permit2_payload_valid_after": .invalidExactEvmPermit2PayloadValidAfter
            case "invalid_exact_evm_permit2_payload_spender": .invalidExactEvmPermit2PayloadSpender
            case "invalid_exact_evm_permit2_payload_recipient": .invalidExactEvmPermit2PayloadRecipient
            case "invalid_exact_evm_permit2_payload_amount": .invalidExactEvmPermit2PayloadAmount
            case "invalid_exact_svm_payload_transaction": .invalidExactSvmPayloadTransaction
            case "invalid_exact_svm_payload_transaction_amount_mismatch": .invalidExactSvmPayloadTransactionAmountMismatch
            case "invalid_exact_svm_payload_transaction_create_ata_instruction": .invalidExactSvmPayloadTransactionCreateAtaInstruction
            case "invalid_exact_svm_payload_transaction_create_ata_instruction_incorrect_payee": .invalidExactSvmPayloadTransactionCreateAtaInstructionIncorrectPayee
            case "invalid_exact_svm_payload_transaction_create_ata_instruction_incorrect_asset": .invalidExactSvmPayloadTransactionCreateAtaInstructionIncorrectAsset
            case "invalid_exact_svm_payload_transaction_instructions": .invalidExactSvmPayloadTransactionInstructions
            case "invalid_exact_svm_payload_transaction_instructions_length": .invalidExactSvmPayloadTransactionInstructionsLength
            case "invalid_exact_svm_payload_transaction_instructions_compute_limit_instruction": .invalidExactSvmPayloadTransactionInstructionsComputeLimitInstruction
            case "invalid_exact_svm_payload_transaction_instructions_compute_price_instruction": .invalidExactSvmPayloadTransactionInstructionsComputePriceInstruction
            case "invalid_exact_svm_payload_transaction_instructions_compute_price_instruction_too_high": .invalidExactSvmPayloadTransactionInstructionsComputePriceInstructionTooHigh
            case "invalid_exact_svm_payload_transaction_instruction_not_spl_token_transfer_checked": .invalidExactSvmPayloadTransactionInstructionNotSplTokenTransferChecked
            case "invalid_exact_svm_payload_transaction_instruction_not_token_2022_transfer_checked": .invalidExactSvmPayloadTransactionInstructionNotToken2022TransferChecked
            case "invalid_exact_svm_payload_transaction_not_a_transfer_instruction": .invalidExactSvmPayloadTransactionNotATransferInstruction
            case "invalid_exact_svm_payload_transaction_cannot_derive_receiver_ata": .invalidExactSvmPayloadTransactionCannotDeriveReceiverAta
            case "invalid_exact_svm_payload_transaction_receiver_ata_not_found": .invalidExactSvmPayloadTransactionReceiverAtaNotFound
            case "invalid_exact_svm_payload_transaction_sender_ata_not_found": .invalidExactSvmPayloadTransactionSenderAtaNotFound
            case "invalid_exact_svm_payload_transaction_simulation_failed": .invalidExactSvmPayloadTransactionSimulationFailed
            case "invalid_exact_svm_payload_transaction_transfer_to_incorrect_ata": .invalidExactSvmPayloadTransactionTransferToIncorrectAta
            case "invalid_exact_svm_payload_transaction_fee_payer_included_in_instruction_accounts": .invalidExactSvmPayloadTransactionFeePayerIncludedInInstructionAccounts
            case "invalid_exact_svm_payload_transaction_fee_payer_transferring_funds": .invalidExactSvmPayloadTransactionFeePayerTransferringFunds
            case "settle_exact_evm_transaction_confirmation_timed_out": .settleExactEvmTransactionConfirmationTimedOut
            case "settle_exact_node_failure": .settleExactNodeFailure
            case "settle_exact_failed_onchain": .settleExactFailedOnchain
            case "settle_exact_svm_block_height_exceeded": .settleExactSvmBlockHeightExceeded
            case "settle_exact_svm_transaction_confirmation_timed_out": .settleExactSvmTransactionConfirmationTimedOut
            case "settlement_pending": .settlementPending
            case "invalid_batch_settlement_evm_unknown_settle_action": .invalidBatchSettlementEvmUnknownSettleAction
            case "invalid_batch_settlement_evm_claim_payload": .invalidBatchSettlementEvmClaimPayload
            case "invalid_batch_settlement_evm_settle_payload": .invalidBatchSettlementEvmSettlePayload
            case "invalid_batch_settlement_evm_authorizer_address_mismatch": .invalidBatchSettlementEvmAuthorizerAddressMismatch
            case "invalid_batch_settlement_evm_claim_simulation_failed": .invalidBatchSettlementEvmClaimSimulationFailed
            case "invalid_batch_settlement_evm_claim_transaction_failed": .invalidBatchSettlementEvmClaimTransactionFailed
            case "invalid_batch_settlement_evm_deposit_transaction_failed": .invalidBatchSettlementEvmDepositTransactionFailed
            case "invalid_batch_settlement_evm_refund_simulation_failed": .invalidBatchSettlementEvmRefundSimulationFailed
            case "invalid_batch_settlement_evm_refund_transaction_failed": .invalidBatchSettlementEvmRefundTransactionFailed
            case "invalid_batch_settlement_evm_settle_simulation_failed": .invalidBatchSettlementEvmSettleSimulationFailed
            case "invalid_batch_settlement_evm_settle_transaction_failed": .invalidBatchSettlementEvmSettleTransactionFailed
            case "invalid_batch_settlement_evm_transaction_reverted": .invalidBatchSettlementEvmTransactionReverted
            case "invalid_batch_settlement_evm_wait_for_receipt_failed": .invalidBatchSettlementEvmWaitForReceiptFailed
            case "invalid_batch_settlement_evm_erc20_approval_broadcast_failed": .invalidBatchSettlementEvmErc20ApprovalBroadcastFailed
            case "invalid_batch_settlement_evm_channel_id_mismatch": .invalidBatchSettlementEvmChannelIdMismatch
            case "invalid_batch_settlement_evm_channel_state_read_failed": .invalidBatchSettlementEvmChannelStateReadFailed
            case "invalid_batch_settlement_evm_cumulative_below_claimed": .invalidBatchSettlementEvmCumulativeBelowClaimed
            case "invalid_batch_settlement_evm_cumulative_exceeds_balance": .invalidBatchSettlementEvmCumulativeExceedsBalance
            case "invalid_batch_settlement_evm_eip2612_amount_mismatch": .invalidBatchSettlementEvmEip2612AmountMismatch
            case "invalid_batch_settlement_evm_eip2612_asset_mismatch": .invalidBatchSettlementEvmEip2612AssetMismatch
            case "invalid_batch_settlement_evm_eip2612_deadline_expired": .invalidBatchSettlementEvmEip2612DeadlineExpired
            case "invalid_batch_settlement_evm_eip2612_invalid_format": .invalidBatchSettlementEvmEip2612InvalidFormat
            case "invalid_batch_settlement_evm_eip2612_invalid_signature": .invalidBatchSettlementEvmEip2612InvalidSignature
            case "invalid_batch_settlement_evm_eip2612_owner_mismatch": .invalidBatchSettlementEvmEip2612OwnerMismatch
            case "invalid_batch_settlement_evm_eip2612_spender_mismatch": .invalidBatchSettlementEvmEip2612SpenderMismatch
            case "invalid_batch_settlement_evm_erc20_approval_asset_mismatch": .invalidBatchSettlementEvmErc20ApprovalAssetMismatch
            case "invalid_batch_settlement_evm_erc20_approval_from_mismatch": .invalidBatchSettlementEvmErc20ApprovalFromMismatch
            case "invalid_batch_settlement_evm_erc20_approval_invalid_format": .invalidBatchSettlementEvmErc20ApprovalInvalidFormat
            case "invalid_batch_settlement_evm_erc20_approval_unavailable": .invalidBatchSettlementEvmErc20ApprovalUnavailable
            case "invalid_batch_settlement_evm_erc20_approval_wrong_spender": .invalidBatchSettlementEvmErc20ApprovalWrongSpender
            case "invalid_batch_settlement_evm_erc3009_authorization_required": .invalidBatchSettlementEvmErc3009AuthorizationRequired
            case "invalid_batch_settlement_evm_insufficient_balance": .invalidBatchSettlementEvmInsufficientBalance
            case "invalid_batch_settlement_evm_deposit_payload": .invalidBatchSettlementEvmDepositPayload
            case "invalid_batch_settlement_evm_receive_authorization_signature": .invalidBatchSettlementEvmReceiveAuthorizationSignature
            case "invalid_batch_settlement_evm_refund_payload": .invalidBatchSettlementEvmRefundPayload
            case "invalid_batch_settlement_evm_voucher_payload": .invalidBatchSettlementEvmVoucherPayload
            case "invalid_batch_settlement_evm_voucher_signature": .invalidBatchSettlementEvmVoucherSignature
            case "invalid_batch_settlement_evm_missing_eip712_domain": .invalidBatchSettlementEvmMissingEip712Domain
            case "invalid_batch_settlement_evm_payload_authorization_valid_after": .invalidBatchSettlementEvmPayloadAuthorizationValidAfter
            case "invalid_batch_settlement_evm_payload_authorization_valid_before": .invalidBatchSettlementEvmPayloadAuthorizationValidBefore
            case "invalid_batch_settlement_evm_permit2_allowance_required": .invalidBatchSettlementEvmPermit2AllowanceRequired
            case "invalid_batch_settlement_evm_permit2_amount_mismatch": .invalidBatchSettlementEvmPermit2AmountMismatch
            case "invalid_batch_settlement_evm_permit2_authorization_required": .invalidBatchSettlementEvmPermit2AuthorizationRequired
            case "invalid_batch_settlement_evm_permit2_deadline_expired": .invalidBatchSettlementEvmPermit2DeadlineExpired
            case "invalid_batch_settlement_evm_permit2_invalid_signature": .invalidBatchSettlementEvmPermit2InvalidSignature
            case "invalid_batch_settlement_evm_permit2_invalid_spender": .invalidBatchSettlementEvmPermit2InvalidSpender
            case "invalid_batch_settlement_evm_receiver_authorizer_mismatch": .invalidBatchSettlementEvmReceiverAuthorizerMismatch
            case "invalid_batch_settlement_evm_receiver_mismatch": .invalidBatchSettlementEvmReceiverMismatch
            case "invalid_batch_settlement_evm_rpc_read_failed": .invalidBatchSettlementEvmRpcReadFailed
            case "invalid_batch_settlement_evm_token_mismatch": .invalidBatchSettlementEvmTokenMismatch
            case "invalid_batch_settlement_evm_withdraw_delay_mismatch": .invalidBatchSettlementEvmWithdrawDelayMismatch
            case "invalid_batch_settlement_evm_withdraw_delay_out_of_range": .invalidBatchSettlementEvmWithdrawDelayOutOfRange
            case "invalid_batch_settlement_evm_scheme": .invalidBatchSettlementEvmScheme
            case "invalid_batch_settlement_evm_network_mismatch": .invalidBatchSettlementEvmNetworkMismatch
            case "invalid_batch_settlement_evm_payload_type": .invalidBatchSettlementEvmPayloadType
            case "invalid_batch_settlement_evm_channel_not_found": .invalidBatchSettlementEvmChannelNotFound
            case "invalid_batch_settlement_evm_deposit_simulation_failed": .invalidBatchSettlementEvmDepositSimulationFailed
            case "invalid_exact_evm_scheme": .invalidExactEvmScheme
            case "invalid_exact_evm_network_mismatch": .invalidExactEvmNetworkMismatch
            case "invalid_exact_evm_payload": .invalidExactEvmPayload
            case "invalid_exact_evm_payload_missing_signature": .invalidExactEvmPayloadMissingSignature
            case "invalid_exact_evm_failed_to_get_network_config": .invalidExactEvmFailedToGetNetworkConfig
            case "invalid_exact_evm_missing_eip712_domain": .invalidExactEvmMissingEip712Domain
            case "invalid_exact_evm_recipient_mismatch": .invalidExactEvmRecipientMismatch
            case "invalid_exact_evm_authorization_value": .invalidExactEvmAuthorizationValue
            case "invalid_exact_evm_required_amount": .invalidExactEvmRequiredAmount
            case "invalid_exact_evm_payload_authorization_value_mismatch": .invalidExactEvmPayloadAuthorizationValueMismatch
            case "invalid_exact_evm_failed_to_check_nonce": .invalidExactEvmFailedToCheckNonce
            case "invalid_exact_evm_nonce_already_used": .invalidExactEvmNonceAlreadyUsed
            case "invalid_exact_evm_failed_to_get_balance": .invalidExactEvmFailedToGetBalance
            case "invalid_exact_evm_insufficient_balance": .invalidExactEvmInsufficientBalance
            case "invalid_exact_evm_signature_format": .invalidExactEvmSignatureFormat
            case "invalid_exact_evm_failed_to_verify_signature": .invalidExactEvmFailedToVerifySignature
            case "invalid_exact_evm_signature": .invalidExactEvmSignature
            case "invalid_exact_evm_token_name_mismatch": .invalidExactEvmTokenNameMismatch
            case "invalid_exact_evm_token_version_mismatch": .invalidExactEvmTokenVersionMismatch
            case "invalid_exact_evm_eip3009_not_supported": .invalidExactEvmEip3009NotSupported
            case "invalid_exact_evm_transaction_simulation_failed": .invalidExactEvmTransactionSimulationFailed
            case "invalid_exact_evm_verification_failed": .invalidExactEvmVerificationFailed
            case "invalid_exact_evm_failed_to_parse_signature": .invalidExactEvmFailedToParseSignature
            case "invalid_exact_evm_failed_to_check_deployment": .invalidExactEvmFailedToCheckDeployment
            case "invalid_exact_evm_failed_to_execute_transfer": .invalidExactEvmFailedToExecuteTransfer
            case "invalid_exact_evm_failed_to_get_receipt": .invalidExactEvmFailedToGetReceipt
            case "invalid_exact_evm_transaction_failed": .invalidExactEvmTransactionFailed
            case "invalid_exact_evm_payload_undeployed_smart_wallet": .invalidExactEvmPayloadUndeployedSmartWallet
            case "smart_wallet_deployment_failed": .smartWalletDeploymentFailed
            case "unsupported_payload_type": .unsupportedPayloadType
            case "invalid_erc20_approval_extension_format": .invalidErc20ApprovalExtensionFormat
            case "erc20_approval_tx_failed": .erc20ApprovalTxFailed
            case "erc20_approval_from_mismatch": .erc20ApprovalFromMismatch
            case "erc20_approval_asset_mismatch": .erc20ApprovalAssetMismatch
            case "erc20_approval_spender_not_permit2": .erc20ApprovalSpenderNotPermit2
            case "erc20_approval_tx_parse_failed": .erc20ApprovalTxParseFailed
            case "erc20_approval_tx_wrong_target": .erc20ApprovalTxWrongTarget
            case "erc20_approval_tx_wrong_selector": .erc20ApprovalTxWrongSelector
            case "erc20_approval_tx_wrong_spender": .erc20ApprovalTxWrongSpender
            case "erc20_approval_tx_signer_mismatch": .erc20ApprovalTxSignerMismatch
            case "erc20_approval_tx_invalid_signature": .erc20ApprovalTxInvalidSignature
            case "invalid_exact_evm_unsupported_scheme": .invalidExactEvmUnsupportedScheme
            case "invalid_exact_evm_extra_field": .invalidExactEvmExtraField
            case "invalid_exact_evm_payload_recipient_mismatch": .invalidExactEvmPayloadRecipientMismatch
            case "invalid_exact_evm_insufficient_funds": .invalidExactEvmInsufficientFunds
            case "invalid_exact_evm_transaction_state": .invalidExactEvmTransactionState
            case "invalid_permit2_spender": .invalidPermit2Spender
            case "invalid_permit2_recipient_mismatch": .invalidPermit2RecipientMismatch
            case "permit2_deadline_expired": .permit2DeadlineExpired
            case "permit2_not_yet_valid": .permit2NotYetValid
            case "permit2_amount_mismatch": .permit2AmountMismatch
            case "permit2_token_mismatch": .permit2TokenMismatch
            case "invalid_permit2_signature": .invalidPermit2Signature
            case "permit2_allowance_required": .permit2AllowanceRequired
            case "permit2_invalid_amount": .permit2InvalidAmount
            case "permit2_invalid_destination": .permit2InvalidDestination
            case "permit2_invalid_owner": .permit2InvalidOwner
            case "permit2_payment_too_early": .permit2PaymentTooEarly
            case "permit2_invalid_nonce": .permit2InvalidNonce
            case "permit2_2612_amount_mismatch": .permit22612AmountMismatch
            case "permit2_simulation_failed": .permit2SimulationFailed
            case "permit2_insufficient_balance": .permit2InsufficientBalance
            case "permit2_proxy_not_deployed": .permit2ProxyNotDeployed
            case "erc20_approval_insufficient_eth_for_gas": .erc20ApprovalInsufficientEthForGas
            case "erc20_approval_broadcast_failed": .erc20ApprovalBroadcastFailed
            case "invalid_exact_solana_unsupported_scheme": .invalidExactSolanaUnsupportedScheme
            case "invalid_exact_solana_network_mismatch": .invalidExactSolanaNetworkMismatch
            case "invalid_exact_solana_payload_missing_fee_payer": .invalidExactSolanaPayloadMissingFeePayer
            case "invalid_exact_solana_fee_payer_not_managed_by_facilitator": .invalidExactSolanaFeePayerNotManagedByFacilitator
            case "invalid_exact_solana_payload_transaction": .invalidExactSolanaPayloadTransaction
            case "invalid_exact_solana_payload_transaction_could_not_be_decoded": .invalidExactSolanaPayloadTransactionCouldNotBeDecoded
            case "invalid_exact_solana_payload_transaction_instructions_length": .invalidExactSolanaPayloadTransactionInstructionsLength
            case "invalid_exact_solana_payload_unknown_fourth_instruction": .invalidExactSolanaPayloadUnknownFourthInstruction
            case "invalid_exact_solana_payload_unknown_fifth_instruction": .invalidExactSolanaPayloadUnknownFifthInstruction
            case "invalid_exact_solana_payload_unknown_sixth_instruction": .invalidExactSolanaPayloadUnknownSixthInstruction
            case "invalid_exact_solana_payload_transaction_instructions_compute_limit_instruction": .invalidExactSolanaPayloadTransactionInstructionsComputeLimitInstruction
            case "invalid_exact_solana_payload_transaction_instructions_compute_price_instruction": .invalidExactSolanaPayloadTransactionInstructionsComputePriceInstruction
            case "invalid_exact_solana_payload_transaction_instructions_compute_price_instruction_too_high": .invalidExactSolanaPayloadTransactionInstructionsComputePriceInstructionTooHigh
            case "invalid_exact_solana_payload_no_transfer_instruction": .invalidExactSolanaPayloadNoTransferInstruction
            case "invalid_exact_solana_payload_transaction_fee_payer_transferring_funds": .invalidExactSolanaPayloadTransactionFeePayerTransferringFunds
            case "invalid_exact_solana_payload_mint_mismatch": .invalidExactSolanaPayloadMintMismatch
            case "invalid_exact_solana_payload_recipient_mismatch": .invalidExactSolanaPayloadRecipientMismatch
            case "invalid_exact_solana_payload_amount_insufficient": .invalidExactSolanaPayloadAmountInsufficient
            case "invalid_exact_solana_invalid_fee_payer": .invalidExactSolanaInvalidFeePayer
            case "invalid_exact_solana_transaction_signing_failed": .invalidExactSolanaTransactionSigningFailed
            case "invalid_exact_solana_transaction_simulation_failed": .invalidExactSolanaTransactionSimulationFailed
            case "invalid_exact_solana_payload_memo_mismatch": .invalidExactSolanaPayloadMemoMismatch
            case "invalid_exact_solana_payload_memo_count": .invalidExactSolanaPayloadMemoCount
            case "invalid_exact_solana_verification_failed": .invalidExactSolanaVerificationFailed
            case "invalid_exact_solana_fee_payer_mismatch": .invalidExactSolanaFeePayerMismatch
            case "invalid_exact_solana_transaction_failed": .invalidExactSolanaTransactionFailed
            case "invalid_exact_solana_transaction_confirmation_failed": .invalidExactSolanaTransactionConfirmationFailed
            case "duplicate_settlement": .duplicateSettlement
            case "invalid_exact_solana_extra_field": .invalidExactSolanaExtraField
            case "batch_settlement_cumulative_amount_mismatch": .batchSettlementCumulativeAmountMismatch
            case "batch_settlement_channel_busy": .batchSettlementChannelBusy
            case "missing_batch_settlement_channel": .missingBatchSettlementChannel
            case "batch_settlement_charge_exceeds_signed_cumulative": .batchSettlementChargeExceedsSignedCumulative
            case "batch_settlement_refund_no_balance": .batchSettlementRefundNoBalance
            case "batch_settlement_refund_amount_invalid": .batchSettlementRefundAmountInvalid
            case "batch_settlement_refund_amount_exceeds_balance": .batchSettlementRefundAmountExceedsBalance
            case "amount_too_low": .amountTooLow
            case "invalid_amount": .invalidAmount
            case "kyt_risk_detected": .kytRiskDetected
            case "permit2_disabled": .permit2Disabled
            case "preflight_validation_failed": .preflightValidationFailed
            case "request_blocked_by_location": .requestBlockedByLocation
            case "self_send_not_allowed": .selfSendNotAllowed
            case "invalid_bazaar_extension": .invalidBazaarExtension
            case "unknown_error": .unknownError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .insufficientFunds: "insufficient_funds"
        case .invalidScheme: "invalid_scheme"
        case .invalidNetwork: "invalid_network"
        case .invalidX402Version: "invalid_x402_version"
        case .invalidPaymentRequirements: "invalid_payment_requirements"
        case .invalidPayload: "invalid_payload"
        case .invalidExactEvmPayloadAuthorizationValue: "invalid_exact_evm_payload_authorization_value"
        case .invalidExactEvmPayloadAuthorizationValueTooLow: "invalid_exact_evm_payload_authorization_value_too_low"
        case .invalidExactEvmPayloadAuthorizationValidAfter: "invalid_exact_evm_payload_authorization_valid_after"
        case .invalidExactEvmPayloadAuthorizationValidBefore: "invalid_exact_evm_payload_authorization_valid_before"
        case .invalidExactEvmPayloadAuthorizationTypedDataMessage: "invalid_exact_evm_payload_authorization_typed_data_message"
        case .invalidExactEvmPayloadAuthorizationFromAddressKyt: "invalid_exact_evm_payload_authorization_from_address_kyt"
        case .invalidExactEvmPayloadAuthorizationToAddressKyt: "invalid_exact_evm_payload_authorization_to_address_kyt"
        case .invalidExactEvmPayloadSignature: "invalid_exact_evm_payload_signature"
        case .invalidExactEvmPayloadSignatureAddress: "invalid_exact_evm_payload_signature_address"
        case .invalidExactEvmPermit2PayloadAllowanceRequired: "invalid_exact_evm_permit2_payload_allowance_required"
        case .invalidExactEvmPermit2PayloadSignature: "invalid_exact_evm_permit2_payload_signature"
        case .invalidExactEvmPermit2PayloadDeadline: "invalid_exact_evm_permit2_payload_deadline"
        case .invalidExactEvmPermit2PayloadValidAfter: "invalid_exact_evm_permit2_payload_valid_after"
        case .invalidExactEvmPermit2PayloadSpender: "invalid_exact_evm_permit2_payload_spender"
        case .invalidExactEvmPermit2PayloadRecipient: "invalid_exact_evm_permit2_payload_recipient"
        case .invalidExactEvmPermit2PayloadAmount: "invalid_exact_evm_permit2_payload_amount"
        case .invalidExactSvmPayloadTransaction: "invalid_exact_svm_payload_transaction"
        case .invalidExactSvmPayloadTransactionAmountMismatch: "invalid_exact_svm_payload_transaction_amount_mismatch"
        case .invalidExactSvmPayloadTransactionCreateAtaInstruction: "invalid_exact_svm_payload_transaction_create_ata_instruction"
        case .invalidExactSvmPayloadTransactionCreateAtaInstructionIncorrectPayee: "invalid_exact_svm_payload_transaction_create_ata_instruction_incorrect_payee"
        case .invalidExactSvmPayloadTransactionCreateAtaInstructionIncorrectAsset: "invalid_exact_svm_payload_transaction_create_ata_instruction_incorrect_asset"
        case .invalidExactSvmPayloadTransactionInstructions: "invalid_exact_svm_payload_transaction_instructions"
        case .invalidExactSvmPayloadTransactionInstructionsLength: "invalid_exact_svm_payload_transaction_instructions_length"
        case .invalidExactSvmPayloadTransactionInstructionsComputeLimitInstruction: "invalid_exact_svm_payload_transaction_instructions_compute_limit_instruction"
        case .invalidExactSvmPayloadTransactionInstructionsComputePriceInstruction: "invalid_exact_svm_payload_transaction_instructions_compute_price_instruction"
        case .invalidExactSvmPayloadTransactionInstructionsComputePriceInstructionTooHigh: "invalid_exact_svm_payload_transaction_instructions_compute_price_instruction_too_high"
        case .invalidExactSvmPayloadTransactionInstructionNotSplTokenTransferChecked: "invalid_exact_svm_payload_transaction_instruction_not_spl_token_transfer_checked"
        case .invalidExactSvmPayloadTransactionInstructionNotToken2022TransferChecked: "invalid_exact_svm_payload_transaction_instruction_not_token_2022_transfer_checked"
        case .invalidExactSvmPayloadTransactionNotATransferInstruction: "invalid_exact_svm_payload_transaction_not_a_transfer_instruction"
        case .invalidExactSvmPayloadTransactionCannotDeriveReceiverAta: "invalid_exact_svm_payload_transaction_cannot_derive_receiver_ata"
        case .invalidExactSvmPayloadTransactionReceiverAtaNotFound: "invalid_exact_svm_payload_transaction_receiver_ata_not_found"
        case .invalidExactSvmPayloadTransactionSenderAtaNotFound: "invalid_exact_svm_payload_transaction_sender_ata_not_found"
        case .invalidExactSvmPayloadTransactionSimulationFailed: "invalid_exact_svm_payload_transaction_simulation_failed"
        case .invalidExactSvmPayloadTransactionTransferToIncorrectAta: "invalid_exact_svm_payload_transaction_transfer_to_incorrect_ata"
        case .invalidExactSvmPayloadTransactionFeePayerIncludedInInstructionAccounts: "invalid_exact_svm_payload_transaction_fee_payer_included_in_instruction_accounts"
        case .invalidExactSvmPayloadTransactionFeePayerTransferringFunds: "invalid_exact_svm_payload_transaction_fee_payer_transferring_funds"
        case .settleExactEvmTransactionConfirmationTimedOut: "settle_exact_evm_transaction_confirmation_timed_out"
        case .settleExactNodeFailure: "settle_exact_node_failure"
        case .settleExactFailedOnchain: "settle_exact_failed_onchain"
        case .settleExactSvmBlockHeightExceeded: "settle_exact_svm_block_height_exceeded"
        case .settleExactSvmTransactionConfirmationTimedOut: "settle_exact_svm_transaction_confirmation_timed_out"
        case .settlementPending: "settlement_pending"
        case .invalidBatchSettlementEvmUnknownSettleAction: "invalid_batch_settlement_evm_unknown_settle_action"
        case .invalidBatchSettlementEvmClaimPayload: "invalid_batch_settlement_evm_claim_payload"
        case .invalidBatchSettlementEvmSettlePayload: "invalid_batch_settlement_evm_settle_payload"
        case .invalidBatchSettlementEvmAuthorizerAddressMismatch: "invalid_batch_settlement_evm_authorizer_address_mismatch"
        case .invalidBatchSettlementEvmClaimSimulationFailed: "invalid_batch_settlement_evm_claim_simulation_failed"
        case .invalidBatchSettlementEvmClaimTransactionFailed: "invalid_batch_settlement_evm_claim_transaction_failed"
        case .invalidBatchSettlementEvmDepositTransactionFailed: "invalid_batch_settlement_evm_deposit_transaction_failed"
        case .invalidBatchSettlementEvmRefundSimulationFailed: "invalid_batch_settlement_evm_refund_simulation_failed"
        case .invalidBatchSettlementEvmRefundTransactionFailed: "invalid_batch_settlement_evm_refund_transaction_failed"
        case .invalidBatchSettlementEvmSettleSimulationFailed: "invalid_batch_settlement_evm_settle_simulation_failed"
        case .invalidBatchSettlementEvmSettleTransactionFailed: "invalid_batch_settlement_evm_settle_transaction_failed"
        case .invalidBatchSettlementEvmTransactionReverted: "invalid_batch_settlement_evm_transaction_reverted"
        case .invalidBatchSettlementEvmWaitForReceiptFailed: "invalid_batch_settlement_evm_wait_for_receipt_failed"
        case .invalidBatchSettlementEvmErc20ApprovalBroadcastFailed: "invalid_batch_settlement_evm_erc20_approval_broadcast_failed"
        case .invalidBatchSettlementEvmChannelIdMismatch: "invalid_batch_settlement_evm_channel_id_mismatch"
        case .invalidBatchSettlementEvmChannelStateReadFailed: "invalid_batch_settlement_evm_channel_state_read_failed"
        case .invalidBatchSettlementEvmCumulativeBelowClaimed: "invalid_batch_settlement_evm_cumulative_below_claimed"
        case .invalidBatchSettlementEvmCumulativeExceedsBalance: "invalid_batch_settlement_evm_cumulative_exceeds_balance"
        case .invalidBatchSettlementEvmEip2612AmountMismatch: "invalid_batch_settlement_evm_eip2612_amount_mismatch"
        case .invalidBatchSettlementEvmEip2612AssetMismatch: "invalid_batch_settlement_evm_eip2612_asset_mismatch"
        case .invalidBatchSettlementEvmEip2612DeadlineExpired: "invalid_batch_settlement_evm_eip2612_deadline_expired"
        case .invalidBatchSettlementEvmEip2612InvalidFormat: "invalid_batch_settlement_evm_eip2612_invalid_format"
        case .invalidBatchSettlementEvmEip2612InvalidSignature: "invalid_batch_settlement_evm_eip2612_invalid_signature"
        case .invalidBatchSettlementEvmEip2612OwnerMismatch: "invalid_batch_settlement_evm_eip2612_owner_mismatch"
        case .invalidBatchSettlementEvmEip2612SpenderMismatch: "invalid_batch_settlement_evm_eip2612_spender_mismatch"
        case .invalidBatchSettlementEvmErc20ApprovalAssetMismatch: "invalid_batch_settlement_evm_erc20_approval_asset_mismatch"
        case .invalidBatchSettlementEvmErc20ApprovalFromMismatch: "invalid_batch_settlement_evm_erc20_approval_from_mismatch"
        case .invalidBatchSettlementEvmErc20ApprovalInvalidFormat: "invalid_batch_settlement_evm_erc20_approval_invalid_format"
        case .invalidBatchSettlementEvmErc20ApprovalUnavailable: "invalid_batch_settlement_evm_erc20_approval_unavailable"
        case .invalidBatchSettlementEvmErc20ApprovalWrongSpender: "invalid_batch_settlement_evm_erc20_approval_wrong_spender"
        case .invalidBatchSettlementEvmErc3009AuthorizationRequired: "invalid_batch_settlement_evm_erc3009_authorization_required"
        case .invalidBatchSettlementEvmInsufficientBalance: "invalid_batch_settlement_evm_insufficient_balance"
        case .invalidBatchSettlementEvmDepositPayload: "invalid_batch_settlement_evm_deposit_payload"
        case .invalidBatchSettlementEvmReceiveAuthorizationSignature: "invalid_batch_settlement_evm_receive_authorization_signature"
        case .invalidBatchSettlementEvmRefundPayload: "invalid_batch_settlement_evm_refund_payload"
        case .invalidBatchSettlementEvmVoucherPayload: "invalid_batch_settlement_evm_voucher_payload"
        case .invalidBatchSettlementEvmVoucherSignature: "invalid_batch_settlement_evm_voucher_signature"
        case .invalidBatchSettlementEvmMissingEip712Domain: "invalid_batch_settlement_evm_missing_eip712_domain"
        case .invalidBatchSettlementEvmPayloadAuthorizationValidAfter: "invalid_batch_settlement_evm_payload_authorization_valid_after"
        case .invalidBatchSettlementEvmPayloadAuthorizationValidBefore: "invalid_batch_settlement_evm_payload_authorization_valid_before"
        case .invalidBatchSettlementEvmPermit2AllowanceRequired: "invalid_batch_settlement_evm_permit2_allowance_required"
        case .invalidBatchSettlementEvmPermit2AmountMismatch: "invalid_batch_settlement_evm_permit2_amount_mismatch"
        case .invalidBatchSettlementEvmPermit2AuthorizationRequired: "invalid_batch_settlement_evm_permit2_authorization_required"
        case .invalidBatchSettlementEvmPermit2DeadlineExpired: "invalid_batch_settlement_evm_permit2_deadline_expired"
        case .invalidBatchSettlementEvmPermit2InvalidSignature: "invalid_batch_settlement_evm_permit2_invalid_signature"
        case .invalidBatchSettlementEvmPermit2InvalidSpender: "invalid_batch_settlement_evm_permit2_invalid_spender"
        case .invalidBatchSettlementEvmReceiverAuthorizerMismatch: "invalid_batch_settlement_evm_receiver_authorizer_mismatch"
        case .invalidBatchSettlementEvmReceiverMismatch: "invalid_batch_settlement_evm_receiver_mismatch"
        case .invalidBatchSettlementEvmRpcReadFailed: "invalid_batch_settlement_evm_rpc_read_failed"
        case .invalidBatchSettlementEvmTokenMismatch: "invalid_batch_settlement_evm_token_mismatch"
        case .invalidBatchSettlementEvmWithdrawDelayMismatch: "invalid_batch_settlement_evm_withdraw_delay_mismatch"
        case .invalidBatchSettlementEvmWithdrawDelayOutOfRange: "invalid_batch_settlement_evm_withdraw_delay_out_of_range"
        case .invalidBatchSettlementEvmScheme: "invalid_batch_settlement_evm_scheme"
        case .invalidBatchSettlementEvmNetworkMismatch: "invalid_batch_settlement_evm_network_mismatch"
        case .invalidBatchSettlementEvmPayloadType: "invalid_batch_settlement_evm_payload_type"
        case .invalidBatchSettlementEvmChannelNotFound: "invalid_batch_settlement_evm_channel_not_found"
        case .invalidBatchSettlementEvmDepositSimulationFailed: "invalid_batch_settlement_evm_deposit_simulation_failed"
        case .invalidExactEvmScheme: "invalid_exact_evm_scheme"
        case .invalidExactEvmNetworkMismatch: "invalid_exact_evm_network_mismatch"
        case .invalidExactEvmPayload: "invalid_exact_evm_payload"
        case .invalidExactEvmPayloadMissingSignature: "invalid_exact_evm_payload_missing_signature"
        case .invalidExactEvmFailedToGetNetworkConfig: "invalid_exact_evm_failed_to_get_network_config"
        case .invalidExactEvmMissingEip712Domain: "invalid_exact_evm_missing_eip712_domain"
        case .invalidExactEvmRecipientMismatch: "invalid_exact_evm_recipient_mismatch"
        case .invalidExactEvmAuthorizationValue: "invalid_exact_evm_authorization_value"
        case .invalidExactEvmRequiredAmount: "invalid_exact_evm_required_amount"
        case .invalidExactEvmPayloadAuthorizationValueMismatch: "invalid_exact_evm_payload_authorization_value_mismatch"
        case .invalidExactEvmFailedToCheckNonce: "invalid_exact_evm_failed_to_check_nonce"
        case .invalidExactEvmNonceAlreadyUsed: "invalid_exact_evm_nonce_already_used"
        case .invalidExactEvmFailedToGetBalance: "invalid_exact_evm_failed_to_get_balance"
        case .invalidExactEvmInsufficientBalance: "invalid_exact_evm_insufficient_balance"
        case .invalidExactEvmSignatureFormat: "invalid_exact_evm_signature_format"
        case .invalidExactEvmFailedToVerifySignature: "invalid_exact_evm_failed_to_verify_signature"
        case .invalidExactEvmSignature: "invalid_exact_evm_signature"
        case .invalidExactEvmTokenNameMismatch: "invalid_exact_evm_token_name_mismatch"
        case .invalidExactEvmTokenVersionMismatch: "invalid_exact_evm_token_version_mismatch"
        case .invalidExactEvmEip3009NotSupported: "invalid_exact_evm_eip3009_not_supported"
        case .invalidExactEvmTransactionSimulationFailed: "invalid_exact_evm_transaction_simulation_failed"
        case .invalidExactEvmVerificationFailed: "invalid_exact_evm_verification_failed"
        case .invalidExactEvmFailedToParseSignature: "invalid_exact_evm_failed_to_parse_signature"
        case .invalidExactEvmFailedToCheckDeployment: "invalid_exact_evm_failed_to_check_deployment"
        case .invalidExactEvmFailedToExecuteTransfer: "invalid_exact_evm_failed_to_execute_transfer"
        case .invalidExactEvmFailedToGetReceipt: "invalid_exact_evm_failed_to_get_receipt"
        case .invalidExactEvmTransactionFailed: "invalid_exact_evm_transaction_failed"
        case .invalidExactEvmPayloadUndeployedSmartWallet: "invalid_exact_evm_payload_undeployed_smart_wallet"
        case .smartWalletDeploymentFailed: "smart_wallet_deployment_failed"
        case .unsupportedPayloadType: "unsupported_payload_type"
        case .invalidErc20ApprovalExtensionFormat: "invalid_erc20_approval_extension_format"
        case .erc20ApprovalTxFailed: "erc20_approval_tx_failed"
        case .erc20ApprovalFromMismatch: "erc20_approval_from_mismatch"
        case .erc20ApprovalAssetMismatch: "erc20_approval_asset_mismatch"
        case .erc20ApprovalSpenderNotPermit2: "erc20_approval_spender_not_permit2"
        case .erc20ApprovalTxParseFailed: "erc20_approval_tx_parse_failed"
        case .erc20ApprovalTxWrongTarget: "erc20_approval_tx_wrong_target"
        case .erc20ApprovalTxWrongSelector: "erc20_approval_tx_wrong_selector"
        case .erc20ApprovalTxWrongSpender: "erc20_approval_tx_wrong_spender"
        case .erc20ApprovalTxSignerMismatch: "erc20_approval_tx_signer_mismatch"
        case .erc20ApprovalTxInvalidSignature: "erc20_approval_tx_invalid_signature"
        case .invalidExactEvmUnsupportedScheme: "invalid_exact_evm_unsupported_scheme"
        case .invalidExactEvmExtraField: "invalid_exact_evm_extra_field"
        case .invalidExactEvmPayloadRecipientMismatch: "invalid_exact_evm_payload_recipient_mismatch"
        case .invalidExactEvmInsufficientFunds: "invalid_exact_evm_insufficient_funds"
        case .invalidExactEvmTransactionState: "invalid_exact_evm_transaction_state"
        case .invalidPermit2Spender: "invalid_permit2_spender"
        case .invalidPermit2RecipientMismatch: "invalid_permit2_recipient_mismatch"
        case .permit2DeadlineExpired: "permit2_deadline_expired"
        case .permit2NotYetValid: "permit2_not_yet_valid"
        case .permit2AmountMismatch: "permit2_amount_mismatch"
        case .permit2TokenMismatch: "permit2_token_mismatch"
        case .invalidPermit2Signature: "invalid_permit2_signature"
        case .permit2AllowanceRequired: "permit2_allowance_required"
        case .permit2InvalidAmount: "permit2_invalid_amount"
        case .permit2InvalidDestination: "permit2_invalid_destination"
        case .permit2InvalidOwner: "permit2_invalid_owner"
        case .permit2PaymentTooEarly: "permit2_payment_too_early"
        case .permit2InvalidNonce: "permit2_invalid_nonce"
        case .permit22612AmountMismatch: "permit2_2612_amount_mismatch"
        case .permit2SimulationFailed: "permit2_simulation_failed"
        case .permit2InsufficientBalance: "permit2_insufficient_balance"
        case .permit2ProxyNotDeployed: "permit2_proxy_not_deployed"
        case .erc20ApprovalInsufficientEthForGas: "erc20_approval_insufficient_eth_for_gas"
        case .erc20ApprovalBroadcastFailed: "erc20_approval_broadcast_failed"
        case .invalidExactSolanaUnsupportedScheme: "invalid_exact_solana_unsupported_scheme"
        case .invalidExactSolanaNetworkMismatch: "invalid_exact_solana_network_mismatch"
        case .invalidExactSolanaPayloadMissingFeePayer: "invalid_exact_solana_payload_missing_fee_payer"
        case .invalidExactSolanaFeePayerNotManagedByFacilitator: "invalid_exact_solana_fee_payer_not_managed_by_facilitator"
        case .invalidExactSolanaPayloadTransaction: "invalid_exact_solana_payload_transaction"
        case .invalidExactSolanaPayloadTransactionCouldNotBeDecoded: "invalid_exact_solana_payload_transaction_could_not_be_decoded"
        case .invalidExactSolanaPayloadTransactionInstructionsLength: "invalid_exact_solana_payload_transaction_instructions_length"
        case .invalidExactSolanaPayloadUnknownFourthInstruction: "invalid_exact_solana_payload_unknown_fourth_instruction"
        case .invalidExactSolanaPayloadUnknownFifthInstruction: "invalid_exact_solana_payload_unknown_fifth_instruction"
        case .invalidExactSolanaPayloadUnknownSixthInstruction: "invalid_exact_solana_payload_unknown_sixth_instruction"
        case .invalidExactSolanaPayloadTransactionInstructionsComputeLimitInstruction: "invalid_exact_solana_payload_transaction_instructions_compute_limit_instruction"
        case .invalidExactSolanaPayloadTransactionInstructionsComputePriceInstruction: "invalid_exact_solana_payload_transaction_instructions_compute_price_instruction"
        case .invalidExactSolanaPayloadTransactionInstructionsComputePriceInstructionTooHigh: "invalid_exact_solana_payload_transaction_instructions_compute_price_instruction_too_high"
        case .invalidExactSolanaPayloadNoTransferInstruction: "invalid_exact_solana_payload_no_transfer_instruction"
        case .invalidExactSolanaPayloadTransactionFeePayerTransferringFunds: "invalid_exact_solana_payload_transaction_fee_payer_transferring_funds"
        case .invalidExactSolanaPayloadMintMismatch: "invalid_exact_solana_payload_mint_mismatch"
        case .invalidExactSolanaPayloadRecipientMismatch: "invalid_exact_solana_payload_recipient_mismatch"
        case .invalidExactSolanaPayloadAmountInsufficient: "invalid_exact_solana_payload_amount_insufficient"
        case .invalidExactSolanaInvalidFeePayer: "invalid_exact_solana_invalid_fee_payer"
        case .invalidExactSolanaTransactionSigningFailed: "invalid_exact_solana_transaction_signing_failed"
        case .invalidExactSolanaTransactionSimulationFailed: "invalid_exact_solana_transaction_simulation_failed"
        case .invalidExactSolanaPayloadMemoMismatch: "invalid_exact_solana_payload_memo_mismatch"
        case .invalidExactSolanaPayloadMemoCount: "invalid_exact_solana_payload_memo_count"
        case .invalidExactSolanaVerificationFailed: "invalid_exact_solana_verification_failed"
        case .invalidExactSolanaFeePayerMismatch: "invalid_exact_solana_fee_payer_mismatch"
        case .invalidExactSolanaTransactionFailed: "invalid_exact_solana_transaction_failed"
        case .invalidExactSolanaTransactionConfirmationFailed: "invalid_exact_solana_transaction_confirmation_failed"
        case .duplicateSettlement: "duplicate_settlement"
        case .invalidExactSolanaExtraField: "invalid_exact_solana_extra_field"
        case .batchSettlementCumulativeAmountMismatch: "batch_settlement_cumulative_amount_mismatch"
        case .batchSettlementChannelBusy: "batch_settlement_channel_busy"
        case .missingBatchSettlementChannel: "missing_batch_settlement_channel"
        case .batchSettlementChargeExceedsSignedCumulative: "batch_settlement_charge_exceeds_signed_cumulative"
        case .batchSettlementRefundNoBalance: "batch_settlement_refund_no_balance"
        case .batchSettlementRefundAmountInvalid: "batch_settlement_refund_amount_invalid"
        case .batchSettlementRefundAmountExceedsBalance: "batch_settlement_refund_amount_exceeds_balance"
        case .amountTooLow: "amount_too_low"
        case .invalidAmount: "invalid_amount"
        case .kytRiskDetected: "kyt_risk_detected"
        case .permit2Disabled: "permit2_disabled"
        case .preflightValidationFailed: "preflight_validation_failed"
        case .requestBlockedByLocation: "request_blocked_by_location"
        case .selfSendNotAllowed: "self_send_not_allowed"
        case .invalidBazaarExtension: "invalid_bazaar_extension"
        case .unknownError: "unknown_error"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Settle.Reply.Create {
    public enum ErrorReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case insufficientFunds
        case invalidScheme
        case invalidNetwork
        case invalidX402Version
        case invalidPaymentRequirements
        case invalidPayload
        case invalidExactEvmPayloadAuthorizationValue
        case invalidExactEvmPayloadAuthorizationValueTooLow
        case invalidExactEvmPayloadAuthorizationValidAfter
        case invalidExactEvmPayloadAuthorizationValidBefore
        case invalidExactEvmPayloadAuthorizationTypedDataMessage
        case invalidExactEvmPayloadAuthorizationFromAddressKyt
        case invalidExactEvmPayloadAuthorizationToAddressKyt
        case invalidExactEvmPayloadSignature
        case invalidExactEvmPayloadSignatureAddress
        case invalidExactEvmPermit2PayloadAllowanceRequired
        case invalidExactEvmPermit2PayloadSignature
        case invalidExactEvmPermit2PayloadDeadline
        case invalidExactEvmPermit2PayloadValidAfter
        case invalidExactEvmPermit2PayloadSpender
        case invalidExactEvmPermit2PayloadRecipient
        case invalidExactEvmPermit2PayloadAmount
        case invalidExactSvmPayloadTransaction
        case invalidExactSvmPayloadTransactionAmountMismatch
        case invalidExactSvmPayloadTransactionCreateAtaInstruction
        case invalidExactSvmPayloadTransactionCreateAtaInstructionIncorrectPayee
        case invalidExactSvmPayloadTransactionCreateAtaInstructionIncorrectAsset
        case invalidExactSvmPayloadTransactionInstructions
        case invalidExactSvmPayloadTransactionInstructionsLength
        case invalidExactSvmPayloadTransactionInstructionsComputeLimitInstruction
        case invalidExactSvmPayloadTransactionInstructionsComputePriceInstruction
        case invalidExactSvmPayloadTransactionInstructionsComputePriceInstructionTooHigh
        case invalidExactSvmPayloadTransactionInstructionNotSplTokenTransferChecked
        case invalidExactSvmPayloadTransactionInstructionNotToken2022TransferChecked
        case invalidExactSvmPayloadTransactionNotATransferInstruction
        case invalidExactSvmPayloadTransactionCannotDeriveReceiverAta
        case invalidExactSvmPayloadTransactionReceiverAtaNotFound
        case invalidExactSvmPayloadTransactionSenderAtaNotFound
        case invalidExactSvmPayloadTransactionSimulationFailed
        case invalidExactSvmPayloadTransactionTransferToIncorrectAta
        case invalidExactSvmPayloadTransactionFeePayerIncludedInInstructionAccounts
        case invalidExactSvmPayloadTransactionFeePayerTransferringFunds
        case settleExactEvmTransactionConfirmationTimedOut
        case settleExactNodeFailure
        case settleExactFailedOnchain
        case settleExactSvmBlockHeightExceeded
        case settleExactSvmTransactionConfirmationTimedOut
        case settlementPending
        case invalidBatchSettlementEvmUnknownSettleAction
        case invalidBatchSettlementEvmClaimPayload
        case invalidBatchSettlementEvmSettlePayload
        case invalidBatchSettlementEvmAuthorizerAddressMismatch
        case invalidBatchSettlementEvmClaimSimulationFailed
        case invalidBatchSettlementEvmClaimTransactionFailed
        case invalidBatchSettlementEvmDepositTransactionFailed
        case invalidBatchSettlementEvmRefundSimulationFailed
        case invalidBatchSettlementEvmRefundTransactionFailed
        case invalidBatchSettlementEvmSettleSimulationFailed
        case invalidBatchSettlementEvmSettleTransactionFailed
        case invalidBatchSettlementEvmTransactionReverted
        case invalidBatchSettlementEvmWaitForReceiptFailed
        case invalidBatchSettlementEvmErc20ApprovalBroadcastFailed
        case invalidBatchSettlementEvmChannelIdMismatch
        case invalidBatchSettlementEvmChannelStateReadFailed
        case invalidBatchSettlementEvmCumulativeBelowClaimed
        case invalidBatchSettlementEvmCumulativeExceedsBalance
        case invalidBatchSettlementEvmEip2612AmountMismatch
        case invalidBatchSettlementEvmEip2612AssetMismatch
        case invalidBatchSettlementEvmEip2612DeadlineExpired
        case invalidBatchSettlementEvmEip2612InvalidFormat
        case invalidBatchSettlementEvmEip2612InvalidSignature
        case invalidBatchSettlementEvmEip2612OwnerMismatch
        case invalidBatchSettlementEvmEip2612SpenderMismatch
        case invalidBatchSettlementEvmErc20ApprovalAssetMismatch
        case invalidBatchSettlementEvmErc20ApprovalFromMismatch
        case invalidBatchSettlementEvmErc20ApprovalInvalidFormat
        case invalidBatchSettlementEvmErc20ApprovalUnavailable
        case invalidBatchSettlementEvmErc20ApprovalWrongSpender
        case invalidBatchSettlementEvmErc3009AuthorizationRequired
        case invalidBatchSettlementEvmInsufficientBalance
        case invalidBatchSettlementEvmDepositPayload
        case invalidBatchSettlementEvmReceiveAuthorizationSignature
        case invalidBatchSettlementEvmRefundPayload
        case invalidBatchSettlementEvmVoucherPayload
        case invalidBatchSettlementEvmVoucherSignature
        case invalidBatchSettlementEvmMissingEip712Domain
        case invalidBatchSettlementEvmPayloadAuthorizationValidAfter
        case invalidBatchSettlementEvmPayloadAuthorizationValidBefore
        case invalidBatchSettlementEvmPermit2AllowanceRequired
        case invalidBatchSettlementEvmPermit2AmountMismatch
        case invalidBatchSettlementEvmPermit2AuthorizationRequired
        case invalidBatchSettlementEvmPermit2DeadlineExpired
        case invalidBatchSettlementEvmPermit2InvalidSignature
        case invalidBatchSettlementEvmPermit2InvalidSpender
        case invalidBatchSettlementEvmReceiverAuthorizerMismatch
        case invalidBatchSettlementEvmReceiverMismatch
        case invalidBatchSettlementEvmRpcReadFailed
        case invalidBatchSettlementEvmTokenMismatch
        case invalidBatchSettlementEvmWithdrawDelayMismatch
        case invalidBatchSettlementEvmWithdrawDelayOutOfRange
        case invalidBatchSettlementEvmScheme
        case invalidBatchSettlementEvmNetworkMismatch
        case invalidBatchSettlementEvmPayloadType
        case invalidBatchSettlementEvmChannelNotFound
        case invalidBatchSettlementEvmDepositSimulationFailed
        case invalidExactEvmScheme
        case invalidExactEvmNetworkMismatch
        case invalidExactEvmPayload
        case invalidExactEvmPayloadMissingSignature
        case invalidExactEvmFailedToGetNetworkConfig
        case invalidExactEvmMissingEip712Domain
        case invalidExactEvmRecipientMismatch
        case invalidExactEvmAuthorizationValue
        case invalidExactEvmRequiredAmount
        case invalidExactEvmPayloadAuthorizationValueMismatch
        case invalidExactEvmFailedToCheckNonce
        case invalidExactEvmNonceAlreadyUsed
        case invalidExactEvmFailedToGetBalance
        case invalidExactEvmInsufficientBalance
        case invalidExactEvmSignatureFormat
        case invalidExactEvmFailedToVerifySignature
        case invalidExactEvmSignature
        case invalidExactEvmTokenNameMismatch
        case invalidExactEvmTokenVersionMismatch
        case invalidExactEvmEip3009NotSupported
        case invalidExactEvmTransactionSimulationFailed
        case invalidExactEvmVerificationFailed
        case invalidExactEvmFailedToParseSignature
        case invalidExactEvmFailedToCheckDeployment
        case invalidExactEvmFailedToExecuteTransfer
        case invalidExactEvmFailedToGetReceipt
        case invalidExactEvmTransactionFailed
        case invalidExactEvmPayloadUndeployedSmartWallet
        case smartWalletDeploymentFailed
        case unsupportedPayloadType
        case invalidErc20ApprovalExtensionFormat
        case erc20ApprovalTxFailed
        case erc20ApprovalFromMismatch
        case erc20ApprovalAssetMismatch
        case erc20ApprovalSpenderNotPermit2
        case erc20ApprovalTxParseFailed
        case erc20ApprovalTxWrongTarget
        case erc20ApprovalTxWrongSelector
        case erc20ApprovalTxWrongSpender
        case erc20ApprovalTxSignerMismatch
        case erc20ApprovalTxInvalidSignature
        case invalidExactEvmUnsupportedScheme
        case invalidExactEvmExtraField
        case invalidExactEvmPayloadRecipientMismatch
        case invalidExactEvmInsufficientFunds
        case invalidExactEvmTransactionState
        case invalidPermit2Spender
        case invalidPermit2RecipientMismatch
        case permit2DeadlineExpired
        case permit2NotYetValid
        case permit2AmountMismatch
        case permit2TokenMismatch
        case invalidPermit2Signature
        case permit2AllowanceRequired
        case permit2InvalidAmount
        case permit2InvalidDestination
        case permit2InvalidOwner
        case permit2PaymentTooEarly
        case permit2InvalidNonce
        case permit22612AmountMismatch
        case permit2SimulationFailed
        case permit2InsufficientBalance
        case permit2ProxyNotDeployed
        case erc20ApprovalInsufficientEthForGas
        case erc20ApprovalBroadcastFailed
        case invalidExactSolanaUnsupportedScheme
        case invalidExactSolanaNetworkMismatch
        case invalidExactSolanaPayloadMissingFeePayer
        case invalidExactSolanaFeePayerNotManagedByFacilitator
        case invalidExactSolanaPayloadTransaction
        case invalidExactSolanaPayloadTransactionCouldNotBeDecoded
        case invalidExactSolanaPayloadTransactionInstructionsLength
        case invalidExactSolanaPayloadUnknownFourthInstruction
        case invalidExactSolanaPayloadUnknownFifthInstruction
        case invalidExactSolanaPayloadUnknownSixthInstruction
        case invalidExactSolanaPayloadTransactionInstructionsComputeLimitInstruction
        case invalidExactSolanaPayloadTransactionInstructionsComputePriceInstruction
        case invalidExactSolanaPayloadTransactionInstructionsComputePriceInstructionTooHigh
        case invalidExactSolanaPayloadNoTransferInstruction
        case invalidExactSolanaPayloadTransactionFeePayerTransferringFunds
        case invalidExactSolanaPayloadMintMismatch
        case invalidExactSolanaPayloadRecipientMismatch
        case invalidExactSolanaPayloadAmountInsufficient
        case invalidExactSolanaInvalidFeePayer
        case invalidExactSolanaTransactionSigningFailed
        case invalidExactSolanaTransactionSimulationFailed
        case invalidExactSolanaPayloadMemoMismatch
        case invalidExactSolanaPayloadMemoCount
        case invalidExactSolanaVerificationFailed
        case invalidExactSolanaFeePayerMismatch
        case invalidExactSolanaTransactionFailed
        case invalidExactSolanaTransactionConfirmationFailed
        case duplicateSettlement
        case invalidExactSolanaExtraField
        case batchSettlementCumulativeAmountMismatch
        case batchSettlementChannelBusy
        case missingBatchSettlementChannel
        case batchSettlementChargeExceedsSignedCumulative
        case batchSettlementRefundNoBalance
        case batchSettlementRefundAmountInvalid
        case batchSettlementRefundAmountExceedsBalance
        case amountTooLow
        case invalidAmount
        case kytRiskDetected
        case permit2Disabled
        case preflightValidationFailed
        case requestBlockedByLocation
        case selfSendNotAllowed
        case invalidBazaarExtension
        case unknownError
        case other(String)
    }
}
