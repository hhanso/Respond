FROM mcr.microsoft.com/devcontainers/dotnet:10.0

RUN curl -fsSL https://deb.nodesource.com/setup_24.x | bash - \
  && apt-get update \
  && apt-get install -y nodejs \
  && apt-get clean -y \
  && rm -rf /var/lib/apt/lists/*
