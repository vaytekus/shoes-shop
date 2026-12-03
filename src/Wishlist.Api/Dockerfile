FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS base
USER $APP_UID
WORKDIR /app
EXPOSE 8080
EXPOSE 8081

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
ARG BUILD_CONFIGURATION=Release
WORKDIR /src
COPY ["Wishlist.Api/Wishlist.Api.csproj", "Wishlist.Api/"]
COPY ["ServiceDefaults/ShoesShop.ServiceDefaults/ShoesShop.ServiceDefaults.csproj", "ServiceDefaults/ShoesShop.ServiceDefaults/"]
COPY ["Shared/ShoesShop.Shared/ShoesShop.Shared.csproj", "Shared/ShoesShop.Shared/"]
RUN dotnet restore "Wishlist.Api/Wishlist.Api.csproj"
COPY . .
WORKDIR /src/Wishlist.Api
RUN dotnet build "./Wishlist.Api.csproj" -c $BUILD_CONFIGURATION -o /app/publish

FROM build AS publish
ARG BUILD_CONFIGURATION=Release
WORKDIR /src/Wishlist.Api
RUN dotnet publish "./Wishlist.Api.csproj" -c $BUILD_CONFIGURATION -o /app/publish /p:UseAppHost=false

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "Wishlist.Api.dll"]
