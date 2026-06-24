from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


def test_control_matrix_covers_core_defi_risks():
    control_matrix = (ROOT / "reports" / "control-matrix.md").read_text(encoding="utf-8")

    for phrase in [
        "Admin key misuse",
        "Oracle manipulation",
        "Emergency response",
        "Liquidity protection",
        "Oracle freshness",
        "Privileged event monitoring",
    ]:
        assert phrase in control_matrix


def test_contract_has_admin_pause_and_oracle_events():
    contract = (ROOT / "contracts" / "SimplifiedLendingPool.sol").read_text(encoding="utf-8")

    assert "modifier onlyAdmin" in contract
    assert "event OracleUpdated" in contract
    assert "event PauseUpdated" in contract
    assert "whenNotPaused" in contract


def test_audit_style_report_has_findings_and_remediation():
    report = (ROOT / "reports" / "audit-style-control-review.md").read_text(encoding="utf-8")

    assert "Executive summary" in report
    assert "Threat model" in report
    assert "Remediation roadmap" in report
    assert report.count("### F-") >= 5
