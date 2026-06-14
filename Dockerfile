FROM node:20-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends git ca-certificates && \
    apt-get upgrade -y && \
    rm -rf /var/lib/apt/lists/*

RUN npm install -g @gitlawb/openclaude@latest

WORKDIR /app

CMD ["sh"]