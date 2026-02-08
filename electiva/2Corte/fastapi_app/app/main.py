# main.py
from fastapi import FastAPI
from app.api.v1 import item_routes

app = FastAPI()

app.include_router(item_routes.router, prefix="/api/v1/item")


@app.get("/api/v1/routes")  
def get_routes():
    return [{"path": route.path, "name": route.name} for route in app.routes]