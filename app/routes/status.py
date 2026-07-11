from fastapi import APIRouter

router = APIRouter(tags=["Platform"])


@router.get("/status")
async def platform_status():
    return {
        "platform": "RAIN",
        "description": "Resilient Adaptive Infrastructure Network",
        "environment": "Development",
        "services": {
            "api": "running",
            "data_pipeline": "available",
            "ml_service": "available"
        }
    }