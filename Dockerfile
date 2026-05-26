
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS base
WORKDIR /repo

FROM base AS build
COPY nuget.config ./nuget.config
COPY nupkgs ./nupkgs
COPY src ./src
WORKDIR /repo/src/Postech.Notifications.Api
RUN dotnet restore Postech.Notifications.Api.csproj
RUN dotnet build Postech.Notifications.Api.csproj -c Release -o /app/build

FROM build AS publish
WORKDIR /repo/src/Postech.Notifications.Api
RUN dotnet publish Postech.Notifications.Api.csproj -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app
COPY --from=publish /app/publish .
EXPOSE 80
ENTRYPOINT ["dotnet", "Postech.Notifications.Api.dll"]
