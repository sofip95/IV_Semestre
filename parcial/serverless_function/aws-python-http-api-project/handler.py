import json


def hello(event, context):
    body = {
        "message": "Hi this is the final exam",
        "input": event,
    }

    response = {"statusCode": 200, "body": json.dumps(body)}

    return response
