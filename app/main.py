from fastapi import FastAPI

from routes.health import router as health_router
from routes.status import router as status_router

app = FastAPI(
    title="RAIN",
    description="Resilient Adaptive Infrastructure Network",
    version="1.0.0"
)

app.include_router(health_router)
app.include_router(status_router)


@app.get("/")
async def root():
    return {
        "project": "RAIN",
        "description": "Cloud-native infrastructure platform for the ADHCRI platform.",
        "version": "1.0.0"
    }