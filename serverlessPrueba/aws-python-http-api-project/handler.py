import json


def holi(event, context):
    body = {
        "message": "Holis Mundo",
    }

    response = {"statusCode": 200, "body": json.dumps(body)}

    return response
