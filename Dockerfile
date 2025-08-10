# Build stage
FROM mcr.microsoft.com/dotnet/sdk:6.0 AS build
WORKDIR /src

# Copy all .csproj files and restore
# This allows Docker to cache the restore step if only code changes
COPY *.csproj ./
RUN dotnet restore

# Copy the rest of the application code
COPY . .

# Publish the application, specifying the project file
# Replace 'YourProjectName.csproj' with the actual name of your main project file
RUN dotnet publish "MyDockerApp.csproj" -c Release -o /app/publish

# Runtime stage
FROM mcr.microsoft.com/dotnet/aspnet:6.0
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "MyDockerApp.dll"]
