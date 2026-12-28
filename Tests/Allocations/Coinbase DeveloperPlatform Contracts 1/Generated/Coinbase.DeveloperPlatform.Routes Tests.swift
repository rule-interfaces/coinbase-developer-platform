#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coinbase_DeveloperPlatform_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Get.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Get.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Replace.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Replace.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Delete.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Delete.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Accounts.Balances.List.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Accounts.Balances.List.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Accounts.Balances.Get.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Accounts.Balances.Get.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Accounts.List.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Accounts.List.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Accounts.Create.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Accounts.Create.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Accounts.Get.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Accounts.Get.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Get.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Customers.Requirements.Get.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.Customers.List.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Customers.List.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Customers.Create.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Customers.Create.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Customers.Get.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Customers.Get.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Customers.Update.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Customers.Update.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Customers.Delete.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Customers.Delete.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.DepositDestinations.List.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.DepositDestinations.List.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.DepositDestinations.Create.route", expected: 3) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.DepositDestinations.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.DepositDestinations.Get.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.DepositDestinations.Get.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Transfers.List.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Transfers.List.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Transfers.Create.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Transfers.Create.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Transfers.Get.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Transfers.Get.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Transfers.Execute.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Transfers.Execute.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Transfers.TravelRule.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Transfers.TravelRule.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options.Get.route", expected: 6) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options.Get.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.List.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.List.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Get.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Get.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Captures.List.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Captures.List.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Captures.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Captures.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Captures.Get.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Captures.Get.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Voids.List.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Voids.List.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Voids.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Voids.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Voids.Get.route", expected: 4) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Voids.Get.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.List.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.List.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Get.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds.Get.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.List.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.List.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Create.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Create.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Get.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Get.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.PaymentSessions.Cancel.route", expected: 4) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.PaymentSessions.Cancel.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Wallet.Options.Get.route", expected: 3) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Wallet.Options.Get.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Wallet.Create.route", expected: 3) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Wallet.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.List.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.List.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Get.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Get.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Options.Get.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Options.Get.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Create.route", expected: 3) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.List.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.List.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Get.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CoinbaseDeveloperPlatformContracts1.Mandates.List.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Mandates.List.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Mandates.Create.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Mandates.Create.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Mandates.Get.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Mandates.Get.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Mandates.Cancel.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Mandates.Cancel.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Create.route", expected: 2) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.Disbursements.List.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Disbursements.List.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Disbursements.Create.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Disbursements.Create.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.Disbursements.Get.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.Disbursements.Get.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.EndUsers.Auth.ValidateToken.Create.route", expected: 2) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EndUsers.Auth.ValidateToken.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Get.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup.Get.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Create.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Create.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.EndUsers.List.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EndUsers.List.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.EndUsers.Create.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EndUsers.Create.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.EndUsers.Get.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EndUsers.Get.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.EndUsers.Evm.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EndUsers.Evm.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.EndUsers.EvmSmartAccount.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EndUsers.EvmSmartAccount.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.EndUsers.Solana.route", expected: 3) { Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EndUsers.Solana.route) }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.List.route", expected: 3) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.List.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Get.route", expected: 3) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Get.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Transaction.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Transaction.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Message.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Message.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.TypedData.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.TypedData.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Send.Transaction.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Send.Transaction.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Send.Send.route", expected: 6) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Send.Send.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Positions.List.route", expected: 7) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Positions.List.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Deposit.Create.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Deposit.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Withdraw.Create.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Withdraw.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.UserOperations.Get.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.UserOperations.Get.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Adjust.Create.route", expected: 6) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Adjust.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Close.Create.route", expected: 6) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Close.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.List.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.List.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Create.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit.Create.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw.Create.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Send.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Send.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Revoke.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Revoke.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Get.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Get.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Delete.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Delete.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Create.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Get.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Get.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Create.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Delete.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Delete.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.Message.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.Message.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.Transaction.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.Transaction.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Transaction.Create.route", expected: 4) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Transaction.Create.route)
            }
            Self.record("CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Send.route", expected: 5) {
                Benchmark.consume(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Send.route)
            }
        }
    }
#endif
