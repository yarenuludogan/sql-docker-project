# Running the Project with Docker Compose

First, make sure you have Docker and Docker Compose installed on your computer. Then,run this command in the project directory:


docker-compose up -d

 Docker will pull the Oracle XE image, create a container, and start it automatically.

## What Gets Set Up

When you run the command above, here's what happens:

An Oracle XE 21 database starts running in a container called `oracle-xe-test`

The database listens on port 1521, so you can connect to it from your computer or other applications

Any SQL scripts in the `db/init` folder are automatically run when the database starts for the first time

## Database Credentials

When connecting to the database, use these credentials:

- **System Password**: `oracle`
- **App User**: `app`
- **App User Password**: `app`

Connect to the database at: `localhost:1521`

## Useful Commands

Stop the database when you're done:
```bash
docker-compose down
```

View the database logs:
```bash
docker-compose logs -f oracle-xe
```

Restart the database:
```bash
docker-compose restart
```

You can use SQLPlus to see sql results using:

docker exec -i oracle-xe-test sqlplus app/app@XEPDB1 < db/init/Creation.sql
docker exec -i oracle-xe-test sqlplus app/app@XEPDB1 < db/init/Solution.sql

// Note that it will only show results related to a small part of database I added to Creation.sql thus I added screenshots of results belong to database that was given in csv files in the task.

## Connecting to the Database

You can connect from any SQL client using:
- **Host**: localhost
- **Port**: 1521
- **Service Name**: XEPDB1 (or use ORCL for the default database)
- **Username**: app 
- **Password**: app 
