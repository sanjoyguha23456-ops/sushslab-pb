FROM alpine:3.20

WORKDIR /app

RUN apk add --no-cache wget unzip ca-certificates

RUN wget https://github.com/pocketbase/pocketbase/releases/download/v0.23.0/pocketbase_0.23.0_linux_amd64.zip && unzip pocketbase_0.23.0_linux_amd64.zip && rm pocketbase_0.23.0_linux_amd64.zip && chmod +x pocketbase

EXPOSE 8090

CMD ["sh", "-c", "if [ -n \"$PB_SUPERUSER_EMAIL\" ]; then ./pocketbase superuser upsert --dir=/data/pb_data \"$PB_SUPERUSER_EMAIL\" \"$PB_SUPERUSER_PASSWORD\" || true; fi; ./pocketbase serve --http=0.0.0.0:8090 --dir=/data/pb_data"]
