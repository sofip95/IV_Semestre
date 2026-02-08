# README for AWS Python HTTP API Project

## Introduction
This project is a serverless function built using the Serverless Framework. It provides an HTTP API that can be deployed on AWS.

## Project Structure
- `handler.py`: It contains the main logic for the AWS Lambda function.
- `serverless.yml`: Configuration file for deploying the function using the Serverless Framework.

## Installation
1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd serverless_function/aws-python-http-api-project
   ```

2. Install the dependencies:
   ```bash
   npm install
   ```

## Running the Service
To run the service locally, use the following command:
```bash
serverless offline
```

## Accessing the API
Once deployed, you will receive an endpoint URL. You can access the API at:
```
<deployed-url>/hello
```