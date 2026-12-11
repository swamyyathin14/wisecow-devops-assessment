
FROM ubuntu:22.04

# Install application dependencies
RUN apt-get update && apt-get install -y \
    bash \
    fortune-mod \
    cowsay \
    netcat-openbsd \
    ca-certificates \
    && ln -sf /usr/games/fortune /usr/local/bin/fortune \
    && ln -sf /usr/games/cowsay /usr/local/bin/cowsay \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy application script

COPY wisecow.sh .

# Give execution permission
RUN chmod +x wisecow.sh

# Application port
EXPOSE 4499

# Start application
CMD ["./wisecow.sh"]
