from fastapi import FastAPI

app =  FastAPI()

@app.get("/holis")
def holiss():
    return {"message": "Holiss, mundo!"}