FROM eclipse-temurin:21-jdk-jammy AS builder
WORKDIR /app
COPY . .
RUN apt-get update && apt-get install -y ant
RUN ant

FROM eclipse-temurin:21-jdk-jammy
WORKDIR /app
COPY --from=builder /build/L2J_Mobius_CT_0_Interlude.zip /app/
RUN apt-get update && apt-get install -y unzip && \
    unzip L2J_Mobius_CT_0_Interlude.zip -d /app/dist && \
    rm L2J_Mobius_CT_0_Interlude.zip

COPY docker-entrypoint-login.sh /app/dist/login/docker-entrypoint.sh
COPY docker-entrypoint-game.sh /app/dist/game/docker-entrypoint.sh

RUN chmod +x /app/dist/login/docker-entrypoint.sh /app/dist/game/docker-entrypoint.sh

WORKDIR /app/dist
