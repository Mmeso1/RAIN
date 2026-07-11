import json
import os

import boto3

sns = boto3.client("sns")

SNS_TOPIC_ARN = os.environ["SNS_TOPIC_ARN"]
PROJECT_NAME = os.environ.get("PROJECT_NAME", "rain")
ENVIRONMENT = os.environ.get("ENVIRONMENT", "dev")

# Placeholder risk threshold. Replace with a real weather/climate data
# provider integration (e.g. NOAA, OpenWeatherMap, AWS Open Data) to drive
# this decision from live forecast data.
RISK_THRESHOLD = 0.7


def evaluate_climate_risk():
    """Returns a mock risk score. Replace with a real forecast lookup."""
    return {"risk_score": 0.0, "source": "placeholder"}


def handler(event, context):
    assessment = evaluate_climate_risk()
    risk_score = assessment["risk_score"]

    if risk_score >= RISK_THRESHOLD:
        message = {
            "project": PROJECT_NAME,
            "environment": ENVIRONMENT,
            "risk_score": risk_score,
            "action": "elevated_climate_risk_detected",
            "recommendation": (
                "Verify disaster recovery readiness, confirm backup "
                "completion, and prepare for increased operational demand."
            ),
        }
        sns.publish(
            TopicArn=SNS_TOPIC_ARN,
            Subject=f"[{PROJECT_NAME}] Elevated climate risk detected",
            Message=json.dumps(message, indent=2),
        )

    return {
        "statusCode": 200,
        "body": json.dumps(assessment),
    }
