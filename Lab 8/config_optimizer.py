import json
from pathlib import Path
from datetime import datetime, timezone


class ConfigOptimizer:
    """Generate a reviewable configuration plan, never change host settings."""
    def apply_recommendations(self, insights_file='ai_insights.json'):
        insights = json.loads(Path(insights_file).read_text())
        allowed = {'CPU', 'Memory', 'Anomaly'}
        recommendations = insights.get('recommendations', [])
        plan = [{'category': r['category'], 'recommendation': r['recommendation'],
                 'status': 'review_required'} for r in recommendations if r['category'] in allowed]
        output = {'timestamp': datetime.now(timezone.utc).isoformat(), 'applied': False, 'plan': plan}
        Path('optimization_plan.json').write_text(json.dumps(output, indent=2))
        return output

    def rollback_changes(self):
        # This implementation never changes the host, so no host rollback is necessary.
        Path('optimization_plan.json').unlink(missing_ok=True)


if __name__ == '__main__':
    print(json.dumps(ConfigOptimizer().apply_recommendations(), indent=2))
