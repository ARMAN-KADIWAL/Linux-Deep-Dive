#!/usr/bin/env python3
"""Small, synthetic analytics examples; never modifies the host or services."""
import argparse
import json
from statistics import mean, pstdev, linear_regression


def forecast(history):
    slope, intercept = linear_regression(range(len(history)), history)
    return round(slope * len(history) + intercept, 2)


def anomaly_score(history, observed):
    spread = pstdev(history)
    if spread == 0:
        return 0.0 if observed == mean(history) else None
    return round(abs(observed - mean(history)) / spread, 2)


def run(lab):
    cpu = [20, 25, 30, 35, 40]
    normal = [10, 11, 9, 10, 10]
    expected = forecast(cpu)
    score = anomaly_score(normal, 30)
    assert expected == 45.0 and score is not None and score > 3
    if lab == 8:
        result = {"predicted_cpu_percent": expected, "recommendation": "retain current allocation"}
    elif lab == 9:
        result = {"baseline_error_counts": normal, "observed": 30, "z_score": score, "anomaly": score > 3}
    elif lab == 10:
        result = {"health_check": "warning", "anomaly_score": score, "automation": "emit alert; no host changes"}
    elif lab == 27:
        peak = forecast([60, 65, 70, 75, 80])
        assert peak == 85.0
        result = {"predicted_cpu_percent": peak, "recommendation": "review capacity before scaling"}
    elif lab == 28:
        metrics = {"cpu": 45, "memory": 82, "disk": 60}
        result = {"synthetic_dashboard": metrics, "alerts": [k for k, v in metrics.items() if v >= 80]}
        assert result["alerts"] == ["memory"]
    elif lab == 29:
        result = {"planned_actions": ["inspect memory pressure", "review error logs", "verify backup"], "applied": False}
    elif lab == 56:
        result = {"predicted_request_rate": forecast([100, 120, 140, 160]), "service_proposal": "review worker capacity", "applied": False}
    elif lab == 64:
        result = {"synthetic_failed_logins": 30, "z_score": score, "review_required": True, "automatic_patching": False}
    elif lab == 81:
        predicted = forecast([40, 50, 60, 70, 80])
        result = {"predicted_mbps": predicted, "proposal": "review redundant capacity", "network_changed": False}
        assert predicted == 90.0
    elif lab == 89:
        result = {"synthetic_metric": 30, "z_score": score, "nagios_status": "CRITICAL", "example_plugin_exit_code": 2}
    else:
        raise ValueError("Unsupported lab")
    return {"lab": lab, "data": "synthetic", "result": result}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("lab", type=int, choices=[8, 9, 10, 27, 28, 29, 56, 64, 81, 89])
    print(json.dumps(run(parser.parse_args().lab), indent=2))
