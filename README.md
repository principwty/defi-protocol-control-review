# DeFi Protocol Control Review

An auditor-style risk and control review of a simplified DeFi lending protocol. This project is designed to show how assurance skills transfer into Web3: identify protocol risks, define control objectives, inspect smart contract logic, document findings, and propose tests.

## Objective

Review a simplified lending pool from the perspective of access control, oracle dependency, admin privileges, liquidity, and user asset protection.

## Scope

- Simplified Solidity contract in `contracts/SimplifiedLendingPool.sol`
- Risk register in `reports/risk-register.md`
- Control matrix in `reports/control-matrix.md`
- Testing notes in `reports/test-findings.md`
- Audit-style report in `reports/audit-style-control-review.md`

## Risks covered

- Admin key misuse
- Oracle manipulation or stale price data
- Missing emergency pause controls
- Liquidity shortfall during withdrawals
- Upgradeability and change management risk

## Quick validation

This repo intentionally avoids depending on a full Solidity toolchain for the first portfolio version. It includes lightweight Python tests that verify the review pack contains the expected control coverage and audit-style findings.

```bash
pip install pytest
pytest
```

## Interview talk track

This project shows that I can read technical control surfaces and convert them into an assurance workpaper: risk, control objective, test procedure, evidence, finding, and remediation.
