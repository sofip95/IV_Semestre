from fastapi import FastAPI

apps = FastAPI()

@apps.get("/hola")
def read_root():
    return {"message": "Hola, mundo!"}

@apps.get("/hola2")
def misegundaAPI():
    return {"message":"Segunda api"}