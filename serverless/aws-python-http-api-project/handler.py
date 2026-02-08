import json


def sofi(event, context):
    body = {
        "Nombre":"Sofía",
        "Apellidos":"Pérez Vanegas",
        "Edad":18,
        "Correo": "sofia.perez.3032@eam.edu.co",
        "Codigo":240220232027
    }

    response = {"statusCode": 200, "body": json.dumps(body)}

    return response

