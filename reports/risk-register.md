# DeFi Lending Protocol Risk Register

| Risk ID | Risk | Impact | Likelihood | Rating | Rationale |
|---|---|---:|---:|---|---|
| R-01 | Admin key misuse | High | Medium | High | Admin can update the oracle and pause protocol activity. |
| R-02 | Oracle manipulation or stale price | High | Medium | High | Collateral value depends on external price feed integrity. |
| R-03 | Missing change management | Medium | Medium | Medium | Privileged configuration changes require monitoring and approval evidence. |
| R-04 | Liquidity shortfall | High | Low | Medium | Withdrawal flows may fail if protocol accounting diverges from actual assets. |
| R-05 | Incomplete event monitoring | Medium | Medium | Medium | Control owners need timely detection of admin and pause events. |

