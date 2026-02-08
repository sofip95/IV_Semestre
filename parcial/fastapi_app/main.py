from fastapi import FastAPI
final_exam = FastAPI()
@final_exam.get("/final_exam")
def dicctionary():
    return {"names": "Sofia and Juan Esteban",
            "lastnames": "Perez Vanegas and Gallego Londono",
            "years" : 19,
            "eamils":"sofia.perez.3032@eam.edu.co and juan.gallego.2849@eam.edu.co",
            "genders":"Female and Male"}