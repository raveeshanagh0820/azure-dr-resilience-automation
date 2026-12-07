"""RTO/RPO Compliance Validator for Multi-Region Azure DR Drills."""


def validate_dr_targets(actual_rto_minutes: float, actual_rpo_minutes: float, max_rto: float = 15.0, max_rpo: float = 5.0) -> dict:
    """Validate observed DR drill metrics against enterprise SLA targets."""
    return {
        "rto_compliant": actual_rto_minutes <= max_rto,
        "rpo_compliant": actual_rpo_minutes <= max_rpo,
        "actual_rto_minutes": actual_rto_minutes,
        "actual_rpo_minutes": actual_rpo_minutes,
        "status": "PASS" if (actual_rto_minutes <= max_rto and actual_rpo_minutes <= max_rpo) else "FAIL",
    }


if __name__ == "__main__":
    print(validate_dr_targets(actual_rto_minutes=11.5, actual_rpo_minutes=3.2))
