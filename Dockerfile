# Use the official .NET 9.0 SDK image as the build image
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build

# Set the working directory
WORKDIR /src

# Copy the solution file and restore dependencies
COPY Indotalent.sln ./
COPY Core/Domain/Domain.csproj Core/Domain/
COPY Core/Application/Application.csproj Core/Application/
COPY Infrastructure/Infrastructure/Infrastructure.csproj Infrastructure/Infrastructure/
COPY Presentation/ASPNET/ASPNET.csproj Presentation/ASPNET/

# Restore dependencies
RUN dotnet restore

# Copy the rest of the source code
COPY . .

# Build the application
RUN dotnet build -c Release -o /app/build

# Publish the application
RUN dotnet publish -c Release -o /app/publish

# Build the runtime image
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS runtime

# Install netcat for wait-for-it.sh
RUN apt-get update && apt-get install -y netcat-openbsd && rm -rf /var/lib/apt/lists/*

# Set the working directory
WORKDIR /app

# Copy the published application from the build stage
COPY --from=build /app/publish .

# Copy and prepare the wait-for-it script
COPY wait-for-it.sh .
RUN chmod +x ./wait-for-it.sh

# Create necessary directories for the application
RUN mkdir -p /app/wwwroot/app_data/images \
    && mkdir -p /app/wwwroot/app_data/docs \
    && mkdir -p /app/wwwroot/app_data/logs

# Expose port 5000
EXPOSE 5000

# Set the entry point
ENTRYPOINT ["./wait-for-it.sh", "sqlserver", "dotnet", "ASPNET.dll"] 