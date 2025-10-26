# Warehouse Management System - Docker Setup

This document provides instructions for running the Warehouse Management System (WHMS) using Docker.

## Prerequisites

- Docker Desktop installed and running
- At least 4GB of available RAM
- At least 10GB of available disk space

## Quick Start

### 1. Clone and Navigate to Project
```bash
cd /Users/valentinavasiliu/Desktop/APPCORRALOPS
```

### 2. Build and Run with Docker Compose
```bash
# Build and start all services
docker-compose up --build

# Or run in detached mode
docker-compose up --build -d
```

### 3. Access the Application
- **Web Application**: http://localhost:5000
- **SQL Server**: localhost:1433
  - Username: `sa`
  - Password: `YourStrong@Passw0rd`

## Services

### Application (Port 5000)
- .NET 9.0 Web Application
- Contains both backend API and frontend
- Auto-restarts on code changes in development mode

### SQL Server (Port 1433)
- SQL Server 2022 Express
- Database: `WHMS-LTE-FS`
- Persistent data storage

## Default Admin Account
- **Email**: admin@root.com
- **Password**: 123456

## Useful Commands

### View Logs
```bash
# View all logs
docker-compose logs

# View specific service logs
docker-compose logs app
docker-compose logs sqlserver

# Follow logs in real-time
docker-compose logs -f app
```

### Stop Services
```bash
# Stop all services
docker-compose down

# Stop and remove volumes (WARNING: This will delete all data)
docker-compose down -v
```

### Rebuild Application
```bash
# Rebuild only the application
docker-compose build app

# Rebuild and restart
docker-compose up --build app
```

### Access Container Shell
```bash
# Access application container
docker-compose exec app bash

# Access SQL Server container
docker-compose exec sqlserver /opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P YourStrong@Passw0rd
```

## Development

### Making Code Changes
1. Make your changes to the source code
2. Rebuild the application: `docker-compose build app`
3. Restart the service: `docker-compose up app`

### Database Migrations
The application will automatically create the database and apply migrations on first run.

### File Storage
- Images are stored in: `/app/wwwroot/app_data/images`
- Documents are stored in: `/app/wwwroot/app_data/docs`
- Logs are stored in: `/app/wwwroot/app_data/logs`

## Troubleshooting

### Port Conflicts
If ports 5000 or 1433 are already in use, modify the `docker-compose.yml` file to use different ports.

### Memory Issues
If you encounter memory issues:
1. Increase Docker Desktop memory allocation
2. Ensure you have at least 4GB available RAM

### Database Connection Issues
1. Wait for SQL Server to fully start (may take 30-60 seconds)
2. Check if the connection string in docker-compose.yml matches your setup
3. Verify the SQL Server container is running: `docker-compose ps`

### Application Won't Start
1. Check logs: `docker-compose logs app`
2. Ensure all required directories exist
3. Verify the Dockerfile is in the root directory

## Production Deployment

For production deployment, consider:
1. Using environment variables for sensitive data
2. Setting up proper SSL/TLS certificates
3. Configuring backup strategies for the database
4. Using a reverse proxy (nginx, traefik)
5. Setting up monitoring and logging solutions

## Environment Variables

Key environment variables that can be customized:
- `ASPNETCORE_ENVIRONMENT`: Development/Production
- `ConnectionStrings__DefaultConnection`: Database connection string
- `SA_PASSWORD`: SQL Server password
- `ASPNETCORE_URLS`: Application URLs

## Support

For issues related to:
- Docker setup: Check Docker Desktop logs
- Application: Check application logs
- Database: Check SQL Server logs 