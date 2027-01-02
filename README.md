# coinbase-developer-platform

An unofficial interface for the Coinbase API. Not affiliated with or endorsed by Coinbase.

Unofficial Swift interface to the Coinbase Developer Platform API.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/coinbase-developer-platform", branch: "main")`
- `.product(name: "Coinbase DeveloperPlatform", package: "coinbase-developer-platform")`
- `.product(name: "Coinbase DeveloperPlatform HTTP Client", package: "coinbase-developer-platform")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Coinbase DeveloperPlatform Test Support", package: "coinbase-developer-platform")`

## Start

`Coinbase.DeveloperPlatform.client(at:key:wallet:now:over:)` signs each request with your API key, and each request that changes a wallet with your Wallet Secret, as Coinbase's own SDKs do. No request was made to Coinbase to check it: the tests check the tokens against the public keys. `swift run --traits Generator "Coinbase DeveloperPlatform Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.

## Products

- `Coinbase DeveloperPlatform` (library)
- `Coinbase DeveloperPlatform HTTP Client` (library)
- `Coinbase DeveloperPlatform Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks`

- `create(_:_:)`: `POST /platform/v2/acceptance/top-up-links`

### `CoinbaseDeveloperPlatformContracts1.Accounts`

- `list(_:)`: `GET /platform/v2/accounts`
- `create(_:_:)`: `POST /platform/v2/accounts`
- `get(accountId:)`: `GET /platform/v2/accounts/{accountId}`

### `CoinbaseDeveloperPlatformContracts1.Accounts.Balances`

- `list(accountId:_:)`: `GET /platform/v2/accounts/{accountId}/balances`
- `get(accountId:asset:)`: `GET /platform/v2/accounts/{accountId}/balances/{asset}`

### `CoinbaseDeveloperPlatformContracts1.Accounts.Policy`

- `get(accountId:)`: `GET /platform/v2/accounts/{accountId}/policy`
- `replace(accountId:_:_:)`: `PUT /platform/v2/accounts/{accountId}/policy`
- `delete(accountId:_:)`: `DELETE /platform/v2/accounts/{accountId}/policy`

### `CoinbaseDeveloperPlatformContracts1.Customers`

- `list(_:)`: `GET /platform/v2/customers`
- `create(_:_:)`: `POST /platform/v2/customers`
- `get(customerId:)`: `GET /platform/v2/customers/{customerId}`
- `update(customerId:_:_:)`: `PUT /platform/v2/customers/{customerId}`
- `delete(customerId:_:)`: `DELETE /platform/v2/customers/{customerId}`

### `CoinbaseDeveloperPlatformContracts1.Customers.Requirements`

- `get(_:)`: `GET /platform/v2/customers/requirements`

### `CoinbaseDeveloperPlatformContracts1.DepositDestinations`

- `list(_:)`: `GET /platform/v2/deposit-destinations`
- `create(_:_:)`: `POST /platform/v2/deposit-destinations`
- `get(depositDestinationId:)`: `GET /platform/v2/deposit-destinations/{depositDestinationId}`

### `CoinbaseDeveloperPlatformContracts1.Disbursements`

- `list(_:)`: `GET /platform/v2/disbursements`
- `create(_:_:)`: `POST /platform/v2/disbursements`
- `get(disbursementId:)`: `GET /platform/v2/disbursements/{disbursementId}`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation`

- `get(userId:address:_:)`: `GET /platform/v2/embedded-wallet-api/end-users/{userId}/address/{address}/delegation`
- `create(userId:address:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/address/{address}/delegation`
- `delete(userId:address:_:_:_:)`: `DELETE /platform/v2/embedded-wallet-api/end-users/{userId}/address/{address}/delegation`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke`

- `create(userId:address:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/address/{address}/delegation/revoke`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation`

- `get(userId:_:)`: `GET /platform/v2/embedded-wallet-api/end-users/{userId}/delegation`
- `delete(userId:_:_:_:)`: `DELETE /platform/v2/embedded-wallet-api/end-users/{userId}/delegation`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Revoke`

- `create(userId:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/delegation/revoke`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation`

- `create(userId:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/eip7702/delegation`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Deposit`

- `create(userId:address:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/{address}/lend/deposit`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Positions`

- `list(userId:address:_:)`: `GET /platform/v2/embedded-wallet-api/end-users/{userId}/evm/{address}/lend/positions`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Withdraw`

- `create(userId:address:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/{address}/lend/withdraw`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Send`

- `send(userId:address:asset:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/{address}/send/{asset}`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Send.Transaction`

- `create(userId:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/send/transaction`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Message`

- `create(userId:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/sign/message`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.Transaction`

- `create(userId:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/sign/transaction`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Sign.TypedData`

- `create(userId:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/sign/typed-data`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts`

- `send(userId:address:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/smart-accounts/{address}/send`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions`

- `list(userId:address:_:)`: `GET /platform/v2/embedded-wallet-api/end-users/{userId}/evm/smart-accounts/{address}/borrow-positions`
- `create(userId:address:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/smart-accounts/{address}/borrow-positions`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Adjust`

- `create(userId:address:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/smart-accounts/{address}/borrow-positions/adjust`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.BorrowPositions.Close`

- `create(userId:address:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/smart-accounts/{address}/borrow-positions/close`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit`

- `create(userId:address:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/smart-accounts/{address}/lend/deposit`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw`

- `create(userId:address:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/evm/smart-accounts/{address}/lend/withdraw`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.UserOperations`

- `get(userId:address:userOpHash:_:)`: `GET /platform/v2/embedded-wallet-api/end-users/{userId}/evm/smart-accounts/{address}/user-operations/{userOpHash}`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send`

- `send(userId:address:asset:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/solana/{address}/send/{asset}`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Transaction`

- `create(userId:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/solana/send/transaction`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.Message`

- `create(userId:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/solana/sign/message`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.Transaction`

- `create(userId:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/solana/sign/transaction`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Sign.X402Payment`

- `create(userId:_:_:_:)`: `POST /platform/v2/embedded-wallet-api/end-users/{userId}/solana/sign/x402-payment`

### `CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts`

- `list(_:)`: `GET /platform/v2/embedded-wallet-api/evm/borrow-products`
- `get(borrowProductId:_:)`: `GET /platform/v2/embedded-wallet-api/evm/borrow-products/{borrowProductId}`

### `CoinbaseDeveloperPlatformContracts1.EndUsers`

- `list(_:)`: `GET /platform/v2/end-users`
- `create(_:_:)`: `POST /platform/v2/end-users`
- `get(userId:)`: `GET /platform/v2/end-users/{userId}`
- `evm(userId:_:_:)`: `POST /platform/v2/end-users/{userId}/evm`
- `evmSmartAccount(userId:_:_:)`: `POST /platform/v2/end-users/{userId}/evm-smart-account`
- `solana(userId:_:_:)`: `POST /platform/v2/end-users/{userId}/solana`

### `CoinbaseDeveloperPlatformContracts1.EndUsers.Auth.ValidateToken`

- `create(_:)`: `POST /platform/v2/end-users/auth/validate-token`

### `CoinbaseDeveloperPlatformContracts1.EndUsers.Import`

- `create(_:_:)`: `POST /platform/v2/end-users/import`

### `CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup`

- `get(_:)`: `GET /platform/v2/end-users/lookup`

### `CoinbaseDeveloperPlatformContracts1.Mandates`

- `list(_:)`: `GET /platform/v2/mandates`
- `create(_:_:)`: `POST /platform/v2/mandates`
- `get(mandateId:)`: `GET /platform/v2/mandates/{mandateId}`
- `cancel(mandateId:_:_:)`: `POST /platform/v2/mandates/{mandateId}/cancel`

### `CoinbaseDeveloperPlatformContracts1.Mandates.Approvals`

- `list(mandateId:_:)`: `GET /platform/v2/mandates/{mandateId}/approvals`
- `get(mandateId:approvalId:)`: `GET /platform/v2/mandates/{mandateId}/approvals/{approvalId}`

### `CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet`

- `create(mandateId:_:_:)`: `POST /platform/v2/mandates/{mandateId}/approvals/wallet`

### `CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet.Options`

- `get(mandateId:_:)`: `GET /platform/v2/mandates/{mandateId}/approvals/wallet/options`

### `CoinbaseDeveloperPlatformContracts1.Mandates.Revocations`

- `list(mandateId:_:)`: `GET /platform/v2/mandates/{mandateId}/revocations`
- `get(mandateId:revocationId:)`: `GET /platform/v2/mandates/{mandateId}/revocations/{revocationId}`

### `CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Wallet`

- `create(mandateId:_:_:)`: `POST /platform/v2/mandates/{mandateId}/revocations/wallet`

### `CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Wallet.Options`

- `get(mandateId:)`: `GET /platform/v2/mandates/{mandateId}/revocations/wallet/options`

### `CoinbaseDeveloperPlatformContracts1.PaymentSessions`

- `list(_:)`: `GET /platform/v2/payment-sessions`
- `create(_:_:)`: `POST /platform/v2/payment-sessions`
- `get(paymentSessionId:)`: `GET /platform/v2/payment-sessions/{paymentSessionId}`
- `cancel(paymentSessionId:_:_:)`: `POST /platform/v2/payment-sessions/{paymentSessionId}/cancel`

### `CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations`

- `list(paymentSessionId:_:)`: `GET /platform/v2/payment-sessions/{paymentSessionId}/authorizations`
- `get(paymentSessionId:authorizationId:)`: `GET /platform/v2/payment-sessions/{paymentSessionId}/authorizations/{authorizationId}`

### `CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.CoinbaseValue`

- `create(paymentSessionId:_:_:)`: `POST /platform/v2/payment-sessions/{paymentSessionId}/authorizations/coinbase`

### `CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Mandate`

- `create(paymentSessionId:_:_:)`: `POST /platform/v2/payment-sessions/{paymentSessionId}/authorizations/mandate`

### `CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet`

- `create(paymentSessionId:_:_:)`: `POST /platform/v2/payment-sessions/{paymentSessionId}/authorizations/wallet`

### `CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.Wallet.Options`

- `get(paymentSessionId:_:)`: `GET /platform/v2/payment-sessions/{paymentSessionId}/authorizations/wallet/options`

### `CoinbaseDeveloperPlatformContracts1.PaymentSessions.Authorizations.X402`

- `create(paymentSessionId:_:)`: `POST /platform/v2/payment-sessions/{paymentSessionId}/authorizations/x402`

### `CoinbaseDeveloperPlatformContracts1.PaymentSessions.Captures`

- `list(paymentSessionId:_:)`: `GET /platform/v2/payment-sessions/{paymentSessionId}/captures`
- `create(paymentSessionId:_:_:)`: `POST /platform/v2/payment-sessions/{paymentSessionId}/captures`
- `get(paymentSessionId:captureId:)`: `GET /platform/v2/payment-sessions/{paymentSessionId}/captures/{captureId}`

### `CoinbaseDeveloperPlatformContracts1.PaymentSessions.Refunds`

- `list(paymentSessionId:_:)`: `GET /platform/v2/payment-sessions/{paymentSessionId}/refunds`
- `create(paymentSessionId:_:_:)`: `POST /platform/v2/payment-sessions/{paymentSessionId}/refunds`
- `get(paymentSessionId:refundId:)`: `GET /platform/v2/payment-sessions/{paymentSessionId}/refunds/{refundId}`

### `CoinbaseDeveloperPlatformContracts1.PaymentSessions.Voids`

- `list(paymentSessionId:_:)`: `GET /platform/v2/payment-sessions/{paymentSessionId}/voids`
- `create(paymentSessionId:_:_:)`: `POST /platform/v2/payment-sessions/{paymentSessionId}/voids`
- `get(paymentSessionId:voidId:)`: `GET /platform/v2/payment-sessions/{paymentSessionId}/voids/{voidId}`

### `CoinbaseDeveloperPlatformContracts1.Transfers`

- `list(_:)`: `GET /platform/v2/transfers`
- `create(_:_:)`: `POST /platform/v2/transfers`
- `get(transferId:)`: `GET /platform/v2/transfers/{transferId}`
- `execute(transferId:_:)`: `POST /platform/v2/transfers/{transferId}/execute`
- `travelRule(transferId:_:_:)`: `POST /platform/v2/transfers/{transferId}/travel-rule`

### `CoinbaseDeveloperPlatformContracts2.Data.Evm.TokenBalances`

- `list(network:address:_:)`: `GET /platform/v2/data/evm/token-balances/{network}/{address}`

### `CoinbaseDeveloperPlatformContracts2.Data.Evm.TokenOwnership`

- `list(network:address:)`: `GET /platform/v2/data/evm/token-ownership/{network}/{address}`

### `CoinbaseDeveloperPlatformContracts2.Data.Query.Grammar`

- `get()`: `GET /platform/v2/data/query/grammar`

### `CoinbaseDeveloperPlatformContracts2.Data.Query.Run`

- `create(_:)`: `POST /platform/v2/data/query/run`

### `CoinbaseDeveloperPlatformContracts2.Data.Query.Schema`

- `get(_:)`: `GET /platform/v2/data/query/schema`

### `CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions`

- `list(_:)`: `GET /platform/v2/data/webhooks/subscriptions`
- `create(_:)`: `POST /platform/v2/data/webhooks/subscriptions`
- `get(subscriptionId:)`: `GET /platform/v2/data/webhooks/subscriptions/{subscriptionId}`
- `replace(subscriptionId:_:)`: `PUT /platform/v2/data/webhooks/subscriptions/{subscriptionId}`
- `delete(subscriptionId:)`: `DELETE /platform/v2/data/webhooks/subscriptions/{subscriptionId}`

### `CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Deliveries`

- `list(subscriptionId:_:)`: `GET /platform/v2/data/webhooks/subscriptions/{subscriptionId}/deliveries`
- `get(subscriptionId:deliveryId:)`: `GET /platform/v2/data/webhooks/subscriptions/{subscriptionId}/deliveries/{deliveryId}`

### `CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Events`

- `get(subscriptionId:_:)`: `GET /platform/v2/data/webhooks/subscriptions/{subscriptionId}/events`

### `CoinbaseDeveloperPlatformContracts2.Data.Webhooks.Subscriptions.Matches`

- `list(subscriptionId:_:)`: `GET /platform/v2/data/webhooks/subscriptions/{subscriptionId}/matches`
- `get(subscriptionId:matchId:)`: `GET /platform/v2/data/webhooks/subscriptions/{subscriptionId}/matches/{matchId}`

### `CoinbaseDeveloperPlatformContracts2.Evm.Accounts`

- `list(_:)`: `GET /platform/v2/evm/accounts`
- `create(_:_:)`: `POST /platform/v2/evm/accounts`
- `get(address:)`: `GET /platform/v2/evm/accounts/{address}`
- `update(address:_:_:)`: `PUT /platform/v2/evm/accounts/{address}`
- `exportAddress(address:_:_:)`: `POST /platform/v2/evm/accounts/{address}/export`

### `CoinbaseDeveloperPlatformContracts2.Evm.Accounts.ByName`

- `get(name:)`: `GET /platform/v2/evm/accounts/by-name/{name}`

### `CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation`

- `create(address:_:_:)`: `POST /platform/v2/evm/accounts/{address}/eip7702/delegation`

### `CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Export.ByName`

- `export(name:_:_:)`: `POST /platform/v2/evm/accounts/export/by-name/{name}`

### `CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import`

- `create(_:_:)`: `POST /platform/v2/evm/accounts/import`

### `CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Deposit`

- `create(address:_:_:)`: `POST /platform/v2/evm/accounts/{address}/lend/deposit`

### `CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.RedeemFees`

- `create(address:_:_:)`: `POST /platform/v2/evm/accounts/{address}/lend/redeem-fees`

### `CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Withdraw`

- `create(address:_:_:)`: `POST /platform/v2/evm/accounts/{address}/lend/withdraw`

### `CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction`

- `create(address:_:_:)`: `POST /platform/v2/evm/accounts/{address}/send/transaction`

### `CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign`

- `callAsFunction(address:_:_:)`: `POST /platform/v2/evm/accounts/{address}/sign`

### `CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.Message`

- `create(address:_:_:)`: `POST /platform/v2/evm/accounts/{address}/sign/message`

### `CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.Transaction`

- `create(address:_:_:)`: `POST /platform/v2/evm/accounts/{address}/sign/transaction`

### `CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData`

- `create(address:_:_:)`: `POST /platform/v2/evm/accounts/{address}/sign/typed-data`

### `CoinbaseDeveloperPlatformContracts2.Evm.Eip7702.DelegationOperations`

- `get(delegationOperationId:)`: `GET /platform/v2/evm/eip7702/delegation-operations/{delegationOperationId}`

### `CoinbaseDeveloperPlatformContracts2.Evm.Faucet`

- `create(_:)`: `POST /platform/v2/evm/faucet`

### `CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts`

- `list(_:)`: `GET /platform/v2/evm/smart-accounts`
- `create(_:_:)`: `POST /platform/v2/evm/smart-accounts`
- `get(address:)`: `GET /platform/v2/evm/smart-accounts/{address}`
- `update(address:_:)`: `PUT /platform/v2/evm/smart-accounts/{address}`

### `CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.ByName`

- `get(name:)`: `GET /platform/v2/evm/smart-accounts/by-name/{name}`

### `CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Deposit`

- `create(address:_:_:)`: `POST /platform/v2/evm/smart-accounts/{address}/lend/deposit`

### `CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.RedeemFees`

- `create(address:_:_:)`: `POST /platform/v2/evm/smart-accounts/{address}/lend/redeem-fees`

### `CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw`

- `create(address:_:_:)`: `POST /platform/v2/evm/smart-accounts/{address}/lend/withdraw`

### `CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions`

- `callAsFunction(address:_:_:)`: `POST /platform/v2/evm/smart-accounts/{address}/spend-permissions`

### `CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.List`

- `get(address:_:)`: `GET /platform/v2/evm/smart-accounts/{address}/spend-permissions/list`

### `CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke`

- `create(address:_:_:)`: `POST /platform/v2/evm/smart-accounts/{address}/spend-permissions/revoke`

### `CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations`

- `create(address:_:)`: `POST /platform/v2/evm/smart-accounts/{address}/user-operations`
- `get(address:userOpHash:)`: `GET /platform/v2/evm/smart-accounts/{address}/user-operations/{userOpHash}`
- `send(address:userOpHash:_:)`: `POST /platform/v2/evm/smart-accounts/{address}/user-operations/{userOpHash}/send`

### `CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend`

- `create(address:_:_:)`: `POST /platform/v2/evm/smart-accounts/{address}/user-operations/prepare-and-send`

### `CoinbaseDeveloperPlatformContracts2.Evm.Swaps`

- `create(_:_:)`: `POST /platform/v2/evm/swaps`

### `CoinbaseDeveloperPlatformContracts2.Evm.Swaps.Quote`

- `get(_:)`: `GET /platform/v2/evm/swaps/quote`

### `CoinbaseDeveloperPlatformContracts2.Evm.TokenBalances`

- `list(network:address:_:)`: `GET /platform/v2/evm/token-balances/{network}/{address}`

### `CoinbaseDeveloperPlatformContracts2.Lend.Positions`

- `list(_:)`: `GET /platform/v2/lend/positions`

### `CoinbaseDeveloperPlatformContracts2.Lend.Vaults`

- `list(_:)`: `GET /platform/v2/lend/vaults`
- `get(vaultId:)`: `GET /platform/v2/lend/vaults/{vaultId}`

### `CoinbaseDeveloperPlatformContracts2.Onramp.Limits`

- `create(_:)`: `POST /platform/v2/onramp/limits`

### `CoinbaseDeveloperPlatformContracts2.Onramp.Limits.Upgrade`

- `create(_:)`: `POST /platform/v2/onramp/limits/upgrade`

### `CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation.Challenges`

- `create()`: `POST /platform/v2/onramp/mobile/attestation/challenges`

### `CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Attestation.Registrations`

- `create(_:)`: `POST /platform/v2/onramp/mobile/attestation/registrations`

### `CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions`

- `create(_:)`: `POST /platform/v2/onramp/mobile/sessions`

### `CoinbaseDeveloperPlatformContracts2.Onramp.Mobile.Sessions.Challenges`

- `create(_:)`: `POST /platform/v2/onramp/mobile/sessions/challenges`

### `CoinbaseDeveloperPlatformContracts2.Onramp.Orders`

- `create(_:_:)`: `POST /platform/v2/onramp/orders`
- `get(orderId:)`: `GET /platform/v2/onramp/orders/{orderId}`

### `CoinbaseDeveloperPlatformContracts2.Onramp.Sessions`

- `create(_:_:)`: `POST /platform/v2/onramp/sessions`

### `CoinbaseDeveloperPlatformContracts2.Onramp.Verifications`

- `create(_:_:)`: `POST /platform/v2/onramp/verifications`
- `submit(verificationId:_:_:)`: `POST /platform/v2/onramp/verifications/{verificationId}/submit`

### `CoinbaseDeveloperPlatformContracts2.PolicyEngine.Policies`

- `list(_:)`: `GET /platform/v2/policy-engine/policies`
- `create(_:_:_:)`: `POST /platform/v2/policy-engine/policies`
- `get(policyId:_:)`: `GET /platform/v2/policy-engine/policies/{policyId}`
- `replace(policyId:_:_:_:)`: `PUT /platform/v2/policy-engine/policies/{policyId}`
- `delete(policyId:_:_:)`: `DELETE /platform/v2/policy-engine/policies/{policyId}`
- `pause(policyId:_:_:_:)`: `POST /platform/v2/policy-engine/policies/{policyId}/pause`
- `resume(policyId:_:_:)`: `POST /platform/v2/policy-engine/policies/{policyId}/resume`

### `CoinbaseDeveloperPlatformContracts2.PolicyEngine.Simulate`

- `create(_:_:)`: `POST /platform/v2/policy-engine/simulate`

### `CoinbaseDeveloperPlatformContracts2.Solana.Accounts`

- `list(_:)`: `GET /platform/v2/solana/accounts`
- `create(_:_:)`: `POST /platform/v2/solana/accounts`
- `get(address:)`: `GET /platform/v2/solana/accounts/{address}`
- `update(address:_:_:)`: `PUT /platform/v2/solana/accounts/{address}`
- `exportAddress(address:_:_:)`: `POST /platform/v2/solana/accounts/{address}/export`

### `CoinbaseDeveloperPlatformContracts2.Solana.Accounts.ByName`

- `get(name:)`: `GET /platform/v2/solana/accounts/by-name/{name}`

### `CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export.ByName`

- `export(name:_:_:)`: `POST /platform/v2/solana/accounts/export/by-name/{name}`

### `CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Import`

- `create(_:_:)`: `POST /platform/v2/solana/accounts/import`

### `CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction`

- `create(_:_:)`: `POST /platform/v2/solana/accounts/send/transaction`

### `CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message`

- `create(address:_:_:)`: `POST /platform/v2/solana/accounts/{address}/sign/message`

### `CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Transaction`

- `create(address:_:_:)`: `POST /platform/v2/solana/accounts/{address}/sign/transaction`

### `CoinbaseDeveloperPlatformContracts2.Solana.Faucet`

- `create(_:)`: `POST /platform/v2/solana/faucet`

### `CoinbaseDeveloperPlatformContracts2.Solana.TokenBalances`

- `list(network:address:_:)`: `GET /platform/v2/solana/token-balances/{network}/{address}`

### `CoinbaseDeveloperPlatformContracts2.X402.Discovery.Bundles`

- `get()`: `GET /platform/v2/x402/discovery/bundles`
- `get(bundleSlug:)`: `GET /platform/v2/x402/discovery/bundles/{bundleSlug}`

### `CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp`

- `create(_:)`: `POST /platform/v2/x402/discovery/mcp`

### `CoinbaseDeveloperPlatformContracts2.X402.Discovery.Merchant`

- `list(_:)`: `GET /platform/v2/x402/discovery/merchant`

### `CoinbaseDeveloperPlatformContracts2.X402.Discovery.Resources`

- `list(_:)`: `GET /platform/v2/x402/discovery/resources`

### `CoinbaseDeveloperPlatformContracts2.X402.Discovery.Search`

- `get(_:)`: `GET /platform/v2/x402/discovery/search`

### `CoinbaseDeveloperPlatformContracts2.X402.Settle`

- `create(_:)`: `POST /platform/v2/x402/settle`

### `CoinbaseDeveloperPlatformContracts2.X402.Supported`

- `get()`: `GET /platform/v2/x402/supported`

### `CoinbaseDeveloperPlatformContracts2.X402.Validate`

- `create(_:)`: `POST /platform/v2/x402/validate`

### `CoinbaseDeveloperPlatformContracts2.X402.Verify`

- `create(_:)`: `POST /platform/v2/x402/verify`

### `CoinbaseDeveloperPlatformContracts3.PaymentMethods`

- `list(_:)`: `GET /platform/v2/payment-methods`
- `get(paymentMethodId:)`: `GET /platform/v2/payment-methods/{paymentMethodId}`

## Laws

- `Coinbase.DeveloperPlatform.API.Laws.reads(_:)`

## Left out

- The events Coinbase sends to your webhooks: the description states them under `webhooks`, which is not read. Verifying their signature is not part of this package either.
- The websocket connections that Coinbase's documentation offers beside the HTTP calls; the description does not state them.
- Signing in an end user: the calls that a developer's own end user makes are sent with that user's token, which you set on the client with `bearer(token:)` of http-client; this package does not obtain or renew it.

## Notice

`Tests/Fixtures/openapi.yaml` is Coinbase's own description, 197 operations, copied unchanged from [coinbase/cdp-sdk](https://github.com/coinbase/cdp-sdk/blob/91e48a6f775d14d0f45292583829e39b59596c21/openapi.yaml). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Coinbase, which neither makes nor endorses it.
