# ----------------------------------------------------------------------
# ETAPA 1: BUILD (Compilación)
# Usamos el SDK 8.0
# ----------------------------------------------------------------------
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ["net-docker-api.csproj", "."]

# Restaura las dependencias (bibliotecas NuGet)
RUN dotnet restore "net-docker-api.csproj"

# Copia el resto del código fuente
COPY . .

# Compila y publica la aplicación
RUN dotnet publish "net-docker-api.csproj" -c Release -o /app/publish

# ----------------------------------------------------------------------
# ETAPA 2: RUNTIME (Ejecución)
# Usamos la imagen de runtime de ASP.NET 8.0 (más pequeña)
# ----------------------------------------------------------------------
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
COPY --from=build /app/publish .

# Define el puerto y el punto de entrada
ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080
ENTRYPOINT ["dotnet", "net-docker-api.dll"]
