# README for Docker Setup

## Introduction
This README provides instructions for setting up a MySQL database using Docker. It includes steps to build and run the container, as well as access the Adminer interface for database management.

## Prerequisites
- Ensure you have Docker and Docker Compose installed on your machine.

## Building the Container
To build the MySQL container, navigate to the Docker directory and run the following command:
```bash
docker-compose build
```

## Running the Container
To start the MySQL container and Adminer, use the following command:
```bash
docker-compose up -d
```

## Accessing Adminer
Once the containers are running, you can access Adminer by navigating to:
```
http://localhost:8085
```
Use the following credentials to log in:
- **System**: MySQL
- **Server**: database_parcial
- **Username**: parcial_user
- **Password**: user123
- **Database**: parcial_db
