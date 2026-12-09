FROM alpine:latest
RUN apk add --no-cache ca-certificates unzip wget
WORKDIR /app
RUN wget https://github.com/pocketbase/pocketbase/releases/download/v0.23.0/pocketbase_0.23.0_linux_amd64.zip && unzip pocketbase_0.23.0_linux_amd64.zip && rm pocketbase_0.23.0_linux_amd64.zip
EXPOSE 8090
CMD ["./pocketbase", "serve", "--http=0.0.0.0:8090", "--dir=/data/pb_data"]
