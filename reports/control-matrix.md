# Control Matrix

| Risk | Control objective | Test procedure | Evidence | Finding |
|---|---|---|---|---|
| Admin key misuse | Only authorized governance can change critical parameters. | Inspect `onlyAdmin` coverage for oracle and pause functions. | `setOracle` and `setPaused` use `onlyAdmin`. | Control exists, but single-admin model should be replaced with multisig or timelock. |
| Oracle manipulation | Price source should be trusted, current, and resilient. | Inspect oracle dependency and check for stale price validation. | `collateralValueUsd` calls `oracle.getPrice(asset)`. | No freshness, bounds, or fallback validation is present. |
| Emergency response | Protocol should support controlled pause for incident response. | Inspect pause modifier coverage. | `deposit` and `withdraw` use `whenNotPaused`. | Pause exists for user flows; governance process should define activation criteria. |
| Change monitoring | Critical changes should emit events for monitoring. | Inspect event emissions for privileged changes. | `OracleUpdated` and `PauseUpdated` are emitted. | Event evidence exists; external alerting is not implemented in the sample. |
| Liquidity protection | Withdrawals should not exceed user balance and should reconcile to asset holdings. | Inspect withdrawal accounting. | `withdraw` checks recorded deposit balance. | User accounting check exists; no asset transfer or solvency check in simplified sample. |
| Oracle freshness | Collateral valuation should reject stale or abnormal price data. | Inspect whether timestamp, bounds, or fallback checks exist. | `collateralValueUsd` accepts the direct oracle return value. | Missing freshness and deviation checks. |
| Privileged event monitoring | Critical admin actions should create monitorable evidence. | Inspect event design and monitoring requirements. | `OracleUpdated` and `PauseUpdated` are emitted. | Contract evidence exists; off-chain alerting is not implemented. |
