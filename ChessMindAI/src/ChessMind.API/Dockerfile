# Build .NET API image
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

# Copy solution and project files
COPY src/ChessMind.API/ChessMind.API.csproj ./ChessMind.API/
COPY src/ChessMind.Application/ChessMind.Application.csproj ./ChessMind.Application/
COPY src/ChessMind.Domain/ChessMind.Domain.csproj ./ChessMind.Domain/
COPY src/ChessMind.Infrastructure/ChessMind.Infrastructure.csproj ./ChessMind.Infrastructure/

# Restore dependencies
RUN dotnet restore ./ChessMind.API/ChessMind.API.csproj

# Copy everything else
COPY . .

# Build
WORKDIR /src/ChessMind.API
RUN dotnet publish -c Release -o /app/publish

# Runtime image
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS runtime
WORKDIR /app
COPY --from=build /app/publish .

# Create non-root user for security
RUN adduser --disabled-password --gecos '' appuser && chown -R appuser /app
USER appuser

EXPOSE 8080

ENTRYPOINT ["dotnet", "ChessMind.API.dll"]
